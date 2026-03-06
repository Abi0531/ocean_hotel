package model;

import java.sql.Timestamp;

public class RoomType {
    private int typeId;
    private String typeName;
    private String description;
    private double basePrice;
    private int maxAdults;
    private int maxChildren;
    private String bedType;
    private String imageUrl;
    private int totalRooms;
    private Timestamp createdAt;
    private Timestamp updatedAt;

    public RoomType() {
    }

    public RoomType(int typeId, String typeName, String description, double basePrice, int maxAdults,
            int maxChildren, String bedType, String imageUrl, int totalRooms,
            Timestamp createdAt, Timestamp updatedAt) {
        this.typeId = typeId;
        this.typeName = typeName;
        this.description = description;
        this.basePrice = basePrice;
        this.maxAdults = maxAdults;
        this.maxChildren = maxChildren;
        this.bedType = bedType;
        this.imageUrl = imageUrl;
        this.totalRooms = totalRooms;
        this.createdAt = createdAt;
        this.updatedAt = updatedAt;
    }

    public int getTypeId() {
        return typeId;
    }

    public void setTypeId(int typeId) {
        this.typeId = typeId;
    }

    public String getTypeName() {
        return typeName;
    }

    public void setTypeName(String typeName) {
        this.typeName = typeName;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public double getBasePrice() {
        return basePrice;
    }

    public void setBasePrice(double basePrice) {
        this.basePrice = basePrice;
    }

    public int getMaxAdults() {
        return maxAdults;
    }

    public void setMaxAdults(int maxAdults) {
        this.maxAdults = maxAdults;
    }

    public int getMaxChildren() {
        return maxChildren;
    }

    public void setMaxChildren(int maxChildren) {
        this.maxChildren = maxChildren;
    }

    public String getBedType() {
        return bedType;
    }

    public void setBedType(String bedType) {
        this.bedType = bedType;
    }

    public String getImageUrl() {
        return imageUrl;
    }

    public void setImageUrl(String imageUrl) {
        this.imageUrl = imageUrl;
    }

    public int getTotalRooms() {
        return totalRooms;
    }

    public void setTotalRooms(int totalRooms) {
        this.totalRooms = totalRooms;
    }

    public Timestamp getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(Timestamp createdAt) {
        this.createdAt = createdAt;
    }

    public Timestamp getUpdatedAt() {
        return updatedAt;
    }

    public void setUpdatedAt(Timestamp updatedAt) {
        this.updatedAt = updatedAt;
    }
}
