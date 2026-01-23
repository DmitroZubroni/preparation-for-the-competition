package com.wavesenterprise.app.domain;
import com.wavesenterprise.app.api.IContract.PostalItemType.*;

import java.util.ArrayList;
import java.util.List;

public class PostItem {

    public String trackNumber;
    public String sender;
    public String recipient;
    public String type; // LETTER, BANDEROL, PACKAGE
    public byte classDeparture;
    public int timeDeparture;
    public double priceDeparture;
    public int weight;
    public int importantValue;
    public double finalCost;
    public String addressTo;
    public String addressFrom;
    public String status; // ACTIVE, DELIVERED, REFUSED
    public List<TransitPoint> transitHistory;
    public long createdAt;

    public PostItem(
            String trackNumber,
            String sender,
            String recipient,
            String type,
            byte classDeparture,
            int weight,
            int importantValue,
            String addressTo,
            String addressFrom
    ) {
        this.trackNumber = trackNumber;
        this.sender = sender;
        this.recipient = recipient;
        this.type = type;
        this.classDeparture = classDeparture;
        this.weight = weight;
        this.importantValue = importantValue;
        this.addressTo = addressTo;
        this.addressFrom = addressFrom;
        this.status = "ACTIVE";
        this.createdAt = System.currentTimeMillis();
        this.transitHistory = new ArrayList<>();

        this.timeDeparture = calcTime(classDeparture);
        this.priceDeparture = calcPrice(classDeparture, weight);
        this.finalCost = this.priceDeparture + importantValue * 0.1;
    }

    public PostItem() {
        this.transitHistory = new ArrayList<>();
    }

    private int calcTime(byte cls) {
        if (cls == 1) return 5;
        if (cls == 2) return 10;
        return 15;
    }

    private double calcPrice(byte cls, int weight) {
        if (cls == 1) return 0.5 * weight;
        if (cls == 2) return 0.3 * weight;
        return 0.1 * weight;
    }

    public void addTransitPoint(String postOfficeId, String employee) {
        transitHistory.add(
                new TransitPoint(postOfficeId, employee, System.currentTimeMillis(), weight)
        );
    }

    public String getTrackNumber() {
        return trackNumber;
    }

    public void setTrackNumber(String trackNumber) {
        this.trackNumber = trackNumber;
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

    public String getType() {
        return type;
    }

    public void setType(String type) {
        this.type = type;
    }

    public byte getClassDeparture() {
        return classDeparture;
    }

    public void setClassDeparture(byte classDeparture) {
        this.classDeparture = classDeparture;
    }

    public int getTimeDeparture() {
        return timeDeparture;
    }

    public void setTimeDeparture(int timeDeparture) {
        this.timeDeparture = timeDeparture;
    }

    public double getPriceDeparture() {
        return priceDeparture;
    }

    public void setPriceDeparture(double priceDeparture) {
        this.priceDeparture = priceDeparture;
    }

    public int getWeight() {
        return weight;
    }

    public void setWeight(int weight) {
        this.weight = weight;
    }

    public int getImportantValue() {
        return importantValue;
    }

    public void setImportantValue(int importantValue) {
        this.importantValue = importantValue;
    }

    public double getFinalCost() {
        return finalCost;
    }

    public void setFinalCost(double finalCost) {
        this.finalCost = finalCost;
    }

    public String getAddressTo() {
        return addressTo;
    }

    public void setAddressTo(String addressTo) {
        this.addressTo = addressTo;
    }

    public String getAddressFrom() {
        return addressFrom;
    }

    public void setAddressFrom(String addressFrom) {
        this.addressFrom = addressFrom;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public List<TransitPoint> getTransitHistory() {
        return transitHistory;
    }

    public void setTransitHistory(List<TransitPoint> transitHistory) {
        this.transitHistory = transitHistory;
    }

    public long getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(long createdAt) {
        this.createdAt = createdAt;
    }
}