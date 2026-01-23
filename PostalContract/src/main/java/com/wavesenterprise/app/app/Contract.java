package com.wavesenterprise.app.app;

import com.wavesenterprise.app.api.IContract;
import com.wavesenterprise.app.domain.TransferItem;
import com.wavesenterprise.sdk.contract.api.annotation.*;
import com.wavesenterprise.sdk.contract.api.domain.ContractCall;
import com.wavesenterprise.sdk.contract.api.state.ContractState;

import com.wavesenterprise.app.domain.PostItem;
import com.wavesenterprise.app.domain.User;
import com.wavesenterprise.sdk.contract.api.state.TypeReference;
import com.wavesenterprise.sdk.contract.api.state.mapping.Mapping;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.*;

import static com.wavesenterprise.app.api.IContract.Keys.*;
import static com.wavesenterprise.app.api.IContract.Role.*;
import static com.wavesenterprise.app.api.IContract.Status.*;


@ContractHandler
public class Contract implements IContract {

    private ContractCall call;
    private ContractState state;

    private Mapping<User> users; // пользователи в системе
    private Mapping<PostItem> postals; // почтовые отправления
    private Mapping<TransferItem> transfers; // переводы
    private Mapping<List<String>> userItems; // отправления пользователя

    // ==================== ИНИЦИАЛИЗАЦИЯ КОНТРАКТА ====================

    public Contract(ContractCall call, ContractState state) {
        this.call = call;
        this.state = state;

        this.users = state.getMapping(new TypeReference<User>(){}, USER_MAPPING);
        this.postals = state.getMapping(new TypeReference<PostItem>(){}, POST_ITEM_MAPPING);
        this.transfers = state.getMapping(new TypeReference<TransferItem>(){}, TRANSFERS_MAPPING);
        this.userItems = state.getMapping(new TypeReference<List<String>>(){}, USER_SENT_ITEMS);
    }

    @ContractInit
    @Override
    public void init() {

        // Создание администратора
        users.put("3NgEjoVu9e2PavxDkRU6ZsX55MyNFy7LeUR", new User ("Семенов Семен Семенович", "ПО г. Ростова-на-Дону",
                "3NgEjoVu9e2PavxDkRU6ZsX55MyNFy7LeUR", 50, ADMIN, "RR344000"));

        // Создание сотрудников почтовых отделений
        users.put("3NosmW2oc9QYCi1xEPUQyyJk2WKDwQpyQnv", new User("Петров Петр Петрович", "ПО г. Ростова-на-Дону",
                "3NosmW2oc9QYCi1xEPUQyyJk2WKDwQpyQnv", 50, EMPLOYEE, "RR344000"));

        users.put("3NwdYkLxcyCH1aP15y5cZdwKu3o6rSNWVyP", new User("Антонов Антон Антонович", "ПО г. Таганрога",
                "3NwdYkLxcyCH1aP15y5cZdwKu3o6rSNWVyP", 50, EMPLOYEE, "RR347900"));

        // Создание обычного пользователя
        users.put("3Ngqy6n5GQbUxNnqqdwWSrinhtknmLFGHLM", new User("Юрьев Юрий Юрьевич", "ул. Примерная, д.1",
                "3Ngqy6n5GQbUxNnqqdwWSrinhtknmLFGHLM", 50, USER, null));
    }

    // ==================== ВСПОМОГАТЕЛЬНЫЕ МЕТОДЫ ====================

    private int dailyCounter = 0; // счётчик отправлений за день

     /// Генерация трек-номера по формату: RR + ДДММГГГГ + порядковый номер + индекс отпр. + индекс получ.
    private String generationTrackNumber(String addressFrom, String addressTo) {
        LocalDateTime now = LocalDateTime.now();
        DateTimeFormatter dateStr = DateTimeFormatter.ofPattern("ddMMyyyy");

        dailyCounter += 1;
        return "RR" + dateStr + dailyCounter + addressFrom + addressTo;
    }


     /// Проверка прав администратора
     private void checkAdmin() {
         if (!ADMIN.equals(getUserOrThrow(call.getCaller()).getRole())) {
             throw new IllegalStateException("Только администратор");
         }
     }

    @ContractAction
    @Override
    /// Получение пользователя по адресу или исключение если не найден
    public User getUserOrThrow(String address) {
        return users.tryGet(address)
                .orElseThrow(() -> new IllegalStateException("Пользователь не найден: " + address));
    }

    @ContractAction
    @Override
     /// Получение почтового отправления по трек-номеру или исключение если не найдено
    public PostItem getPostalOrThrow(String trackNumber) {
        return postals.tryGet(trackNumber)
                .orElseThrow(() -> new IllegalStateException("Отправление не найдено: " + trackNumber));
    }

    @ContractAction
    @Override
     /// Получение денежного перевода по идентификатору
    public TransferItem getTransferOrThrow(String transferId) {
        return transfers.tryGet(transferId)
                .orElseThrow(() -> new IllegalStateException("Перевод не найден: " + transferId));
    }



    // ==================== УПРАВЛЕНИЕ ПОЛЬЗОВАТЕЛЯМИ ====================

    @ContractAction
    @Override
    /// Регистрация
    public void registration(String name, String homeAddress) {
        String caller = call.getCaller();
        if (users.tryGet(caller).isPresent()) {
            throw new IllegalStateException("Пользователь уже зарегистрирован");
        }
        users.put(caller, new User(name, homeAddress, caller, 0, USER, null));
    }

    @ContractAction
    @Override
    /// Изменение персональных данных
    public void setPersonInfo(String name, String homeAddress) {
        User user = getUserOrThrow(call.getCaller());
        user.setName(name);
        user.setHomeAddress(homeAddress);
        users.put(call.getCaller(), user);
    }

    // ==================== ФУНКЦИИ АДМИНИСТРАТОРА ====================

    @ContractAction
    @Override
    /// Добавление или удаление сотрудника
    public void setUserRole(String userAddress, String postId, boolean isEmployee) {
        checkAdmin();
        User user = getUserOrThrow(userAddress);

        if (isEmployee) {
            user.setRole(EMPLOYEE);
            user.setPostId("RR" + postId);
        } else {
            user.setRole(USER);
            user.setPostId(null);
        }
        users.put(userAddress, user);
    }

    @ContractAction
    @Override
    /// Изменения айди почтового отделения для сотрудника
    public void setUserPostId(String userAddress, String postId) {
        checkAdmin();
        User user = getUserOrThrow(userAddress);
        if (!EMPLOYEE.equals(user.getRole())) {
            throw new IllegalStateException("Можно изменять postId только сотрудникам");
        }
        user.setPostId("RR" + postId);
        users.put(userAddress, user);
    }

    // ==================== ПОЧТОВЫЕ ОТПРАВЛЕНИЯ ====================

    /// Отправить почтовое отправление
    @ContractAction
    @Override
    public void sendPostItem(String recipient, String type, byte classDeparture,int weight, int importantValue,String addressTo, String addressFrom) {

        String caller = call.getCaller();
        User sender = getUserOrThrow(caller);

        String trackNumber = generationTrackNumber(addressFrom, addressTo);

        PostItem item = new PostItem(trackNumber, caller, recipient, type,classDeparture, weight, importantValue,addressTo, addressFrom);

        if (sender.getBalance() < item.finalCost) {
            throw new IllegalStateException("Недостаточно средств");
        }

        sender.setBalance(sender.getBalance() - (int) item.finalCost);

        List<String> items = userItems.tryGet(caller).orElse(new ArrayList<>());
        items.add(trackNumber);

        users.put(caller, sender);
        userItems.put(caller, items);
        postals.put(trackNumber, item);
    }

    @ContractAction
    @Override
    ///  Записать данные о почтовом отправлении
    public void addTransitPoint(String trackNumber, String postOfficeId, int weight) {

        String caller = call.getCaller();
        User employee = getUserOrThrow(caller);
        PostItem postItem = getPostalOrThrow(trackNumber);

        if (!EMPLOYEE.equals(employee.getRole())) {
            throw new IllegalStateException("Только сотрудник может выполнять это действие");
        }

        // Проверка работы сотрудника в указанном отделении
        if (!postOfficeId.equals(employee.getPostId())) {
            throw new IllegalStateException("Вы не работаете в этом почтовом отделении");
        }

        postItem.addTransitPoint(postOfficeId, caller);
        postals.put(trackNumber, postItem);
    }

    @ContractAction
    @Override
    /// Получить почтовое отправлении
    public void getPostItem(String trackNumber) {
        String caller = call.getCaller();
        PostItem postItem = getPostalOrThrow(trackNumber);

        if (!caller.equals(postItem.getRecipient())) {
            throw new IllegalStateException("Вы не являетесь получателем этого отправления");
        }

        if (!ACTIVE.equals(postItem.getStatus())) {
            throw new IllegalStateException("Отправление недоступно для получения");
        }

        postItem.setStatus(ACCEPTED);
        postals.put(trackNumber, postItem);
    }

    @ContractAction
    @Override
    /// Отказаться от почтового отправления
    public void refusePostItem(String trackNumber) {
        String caller = call.getCaller();
        PostItem postItem = getPostalOrThrow(trackNumber);

        if (!caller.equals(postItem.getRecipient())) {
            throw new IllegalStateException("Вы не являетесь получателем этого отправления");
        }

        if (!ACTIVE.equals(postItem.getStatus())) {
            throw new IllegalStateException("Нельзя отказаться от этого отправления");
        }

        postItem.setStatus(REFUSE);
        postals.put(trackNumber, postItem);
    }

    // ==================== ДЕНЕЖНЫЕ ПЕРЕВОДЫ ====================

    @ContractAction
    @Override
    ///  Отправить денежный перевод
    public void sendTransfer(String recipient, int amount, int timeLive) {
        if (amount <= 0) {
            throw new IllegalStateException("Сумма перевода должна быть положительной");
        }

        String caller = call.getCaller();
        User sender = getUserOrThrow(caller);
        getUserOrThrow(recipient); // Проверка существования получателя

        if (sender.getBalance() < amount) {
            throw new IllegalStateException("Недостаточно средств на счете");
        }

        String transferId = UUID.randomUUID().toString();

        sender.setBalance(sender.getBalance() - amount);
        users.put(caller, sender);

        TransferItem transferItem = new TransferItem(transferId, caller, recipient, amount, timeLive);
        transfers.put(transferId, transferItem);
    }

    @ContractAction
    @Override
    ///  Принять денежный перевод
    public void getTransfer(String transferId) {
        String caller = call.getCaller();
        User recipientUser = getUserOrThrow(caller);
        TransferItem transferItem = getTransferOrThrow(transferId);

        if (!caller.equals(transferItem.getRecipient())) {
            throw new IllegalStateException("Вы не являетесь получателем этого перевода");
        }

        if (!ACTIVE.equals(transferItem.getStatus())) {
            throw new IllegalStateException("Перевод недоступен для получения");
        }

        if (transferItem.expiresAt < System.currentTimeMillis()) {
            throw new IllegalStateException("Время жизни перевода истекло");
        }

        recipientUser.setBalance(recipientUser.getBalance() + transferItem.getAmount());
        transferItem.setStatus(ACCEPTED);

        users.put(caller, recipientUser);
        transfers.put(transferId, transferItem);
    }

    @ContractAction
    @Override
    /// Отказаться от денежного перевода
    public void refuseTransfer(String transferId) {
        String caller = call.getCaller();
        TransferItem transferItem = getTransferOrThrow(transferId);

        if (!caller.equals(transferItem.getRecipient())) {
            throw new IllegalStateException("Вы не являетесь получателем этого перевода");
        }

        if (!ACTIVE.equals(transferItem.getStatus())) {
            throw new IllegalStateException("Нельзя отказаться от этого перевода");
        }

        // Возврат средств отправителю
        User sender = getUserOrThrow(transferItem.getSender());
        sender.setBalance(sender.getBalance() + transferItem.getAmount());
        transferItem.setStatus(REFUSE);

        users.put(transferItem.getSender(), sender);
        transfers.put(transferId, transferItem);
    }

}