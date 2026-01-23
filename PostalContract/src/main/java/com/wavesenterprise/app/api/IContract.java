package com.wavesenterprise.app.api;

import com.wavesenterprise.app.domain.User;
import com.wavesenterprise.app.domain.PostItem;
import com.wavesenterprise.app.domain.TransferItem;
import com.wavesenterprise.sdk.contract.api.annotation.*;

import java.util.List;

public interface IContract {

    // ==================== ИНИЦИАЛИЗАЦИЯ ====================

    //Инициализация контракта - создание начальных пользователей
    @ContractInit
    void init();

    // ==================== ПОЛУЧЕНИЕ ИНФОРМАЦИИ ====================

    //Получение информации о пользователе
    @ContractAction
    User getUserOrThrow(String userAddress);

    //Отслеживание почтового отправления по трек-номеру
    @ContractAction
    PostItem getPostalOrThrow(String trackNumber);

    // Отслеживание почтового отправления по трек-номеру
    TransferItem getTransferOrThrow(String transferId);

    // ==================== УПРАВЛЕНИЕ ПОЛЬЗОВАТЕЛЯМИ ====================

    // Регистрация нового пользователя в системе
    @ContractAction
    void registration(String name, String homeAddress);

    //Изменение персональных данных пользователя
    @ContractAction
    void setPersonInfo(String name, String homeAddress);

    // ==================== ФУНКЦИИ АДМИНИСТРАТОРА ====================

    //Назначение или снятие роли сотрудника почтового отделения
    @ContractAction
    void setUserRole(String userAddress, String postId, boolean isEmployee);

    //Изменение идентификатора почтового отделения для сотрудника
    @ContractAction
    void setUserPostId(String userAddress, String postId);

    // ==================== ПОЧТОВЫЕ ОТПРАВЛЕНИЯ ====================

    //Отправка почтового отправления пользователем
    @ContractAction
    void sendPostItem(String recipient, String type, byte classDeparture, int weight,  int importantValue, String addressTo, String addressFrom);

    // Запись информации о почтовом отправлении сотрудником
    @ContractAction
    void addTransitPoint(String trackNumber, String postOfficeId, int weight);


    // Получение почтового отправления получателем
    @ContractAction
    void getPostItem(String trackNumber);

    // Отказ от получения почтового отправления     \
    @ContractAction
    void refusePostItem(String trackNumber);

    // ==================== ДЕНЕЖНЫЕ ПЕРЕВОДЫ ====================

    //Отправка денежного перевода
    @ContractAction
    void sendTransfer(String recipient, int amount, int timeLive);

    // Получение денежного перевода получателем
    void getTransfer(String transferId);

    //Отказ от получения денежного перевода
    @ContractAction
    void refuseTransfer(String transferId);


    // ==================== КОНСТАНТЫ ====================

    /** Роли пользователей в системе */
    class Role {
        public static final String ADMIN = "ADMIN";
        public static final String EMPLOYEE = "EMPLOYEE";
        public static final String USER = "USER";
    }

    /** Типы почтовых отправлений */
    class PostalItemType {
        public static final String MESSAGE = "MESSAGE";
        public static final String POSTAL = "POSTAL";
        public static final String BANDEROL = "BANDEROL";
    }

    /** Статусы почтовых отправлений и денежных переводов */
    class Status {
        public static final String ACTIVE = "ACTIVE";
        public static final String REFUSE = "REFUSE";
        public static final String ACCEPTED = "ACCEPTED";
        public static final String CANCELLED = "CANCELLED";
    }

    /** Ключи для хранения данных в состоянии контракта */
    class Keys {
        public static final String USER_MAPPING = "USER_MAPPING";
        public static final String POST_ITEM_MAPPING = "POST_ITEM_MAPPING";
        public static final String TRANSFERS_MAPPING = "TRANSFERS_MAPPING";
        public static final String USER_SENT_ITEMS = "USER_SENT_ITEMS";
        public static final String LAST_DATE = "LAST_DATE";
    }
}