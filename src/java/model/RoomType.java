package model;

public class RoomType {
    private int roomTypeId;
    private String typeName;
    private String description;

    public RoomType() {
    }

    public RoomType(int roomTypeId, String typeName, String description) {
        this.roomTypeId = roomTypeId;
        this.typeName = typeName;
        this.description = description;
    }

    public int getRoomTypeId() {
        return roomTypeId;
    }

    public void setRoomTypeId(int roomTypeId) {
        this.roomTypeId = roomTypeId;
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
}
