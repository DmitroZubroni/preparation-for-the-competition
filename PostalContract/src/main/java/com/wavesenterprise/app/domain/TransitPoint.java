package com.wavesenterprise.app.domain;

public class TransitPoint {

    public String postOfficeId; // Идентификатор почтового отделения (формат: RR + индекс)

    public String employeeAddress; // Адрес сотрудника, обработавшего отправление в блокчейн-системе

    public long timestamp; // Временная метка обработки отправления (в миллисекундах)

    public TransitPoint(String postOfficeId, String employeeAddress, long timestamp, int weight) {
        this.postOfficeId = postOfficeId;
        this.employeeAddress = employeeAddress;
        this.timestamp = timestamp;
    }

    public TransitPoint() {
    }

    public String getPostOfficeId() {
        return postOfficeId;
    }

    public void setPostOfficeId(String postOfficeId) {
        this.postOfficeId = postOfficeId;
    }

    public String getEmployeeAddress() {
        return employeeAddress;
    }

    public void setEmployeeAddress(String employeeAddress) {
        this.employeeAddress = employeeAddress;
    }

    public long getTimestamp() {
        return timestamp;
    }

    public void setTimestamp(long timestamp) {
        this.timestamp = timestamp;
    }
}

