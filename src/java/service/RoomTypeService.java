package service;

import dao.RoomTypeDAO;
import model.RoomType;

import java.sql.SQLException;
import java.util.List;

public class RoomTypeService {
    private RoomTypeDAO roomTypeDAO;

    public RoomTypeService(RoomTypeDAO roomTypeDAO) {
        this.roomTypeDAO = roomTypeDAO;
    }

    public boolean addRoomType(RoomType roomType) {
        try {
            return roomTypeDAO.addRoomType(roomType);
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public RoomType getRoomTypeById(int roomTypeId) {
        try {
            return roomTypeDAO.getRoomTypeById(roomTypeId);
        } catch (SQLException e) {
            e.printStackTrace();
            return null;
        }
    }

    public List<RoomType> getAllRoomTypes() {
        try {
            return roomTypeDAO.getAllRoomTypes();
        } catch (SQLException e) {
            e.printStackTrace();
            return null;
        }
    }

    public boolean updateRoomType(RoomType roomType) {
        try {
            return roomTypeDAO.updateRoomType(roomType);
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean deleteRoomType(int roomTypeId) {
        try {
            return roomTypeDAO.deleteRoomType(roomTypeId);
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}
