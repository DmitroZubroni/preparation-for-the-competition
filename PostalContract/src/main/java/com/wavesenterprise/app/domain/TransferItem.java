package com.wavesenterprise.app.domain;

public class TransferItem {

    public String transferId; //айди перевода
    public String sender; // отправитель
    public String recipient; // получатель
    public int amount; // сумма
    public long createdAt; // время отправления
    public long expiresAt; // время окончания (ms)
    public String status;  // CREATED, ACCEPTED, CANCELLED

    public TransferItem(
            String transferId,
            String sender,
            String recipient,
            int amount,
            int lifeDays
    ) {
        this.transferId = transferId;
        this.sender = sender;
        this.recipient = recipient;
        this.amount = amount;
        this.createdAt = System.currentTimeMillis();
        this.expiresAt = this.createdAt + lifeDays * 5_000L;
        this.status = "CREATED";
    }

    public TransferItem() {}

    public String getTransferId() {
        return transferId;
    }

    public void setTransferId(String transferId) {
        this.transferId = transferId;
    }

    public String getSender() {
        return sender;
    }

    public void setSender(String sender) {
        this.sender = sender;
    }

    public String getRecipient() {
        return recipient;
    }

    public void setRecipient(String recipient) {
        this.recipient = recipient;
    }

    public int getAmount() {
        return amount;
    }

    public void setAmount(int amount) {
        this.amount = amount;
    }

    public long getExpiresAt() {
        return expiresAt;
    }

    public void setExpiresAt(long expiresAt) {
        this.expiresAt = expiresAt;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public long getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(long createdAt) {
        this.createdAt = createdAt;
    }
}