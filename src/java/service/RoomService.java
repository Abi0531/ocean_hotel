package service;

import dao.RoomDAO;
import model.Room;

import java.sql.SQLException;
import java.util.List;

public class RoomService {
    private RoomDAO roomDAO;

    public RoomService(RoomDAO roomDAO) {
        this.roomDAO = roomDAO;
    }

    public boolean addRoom(Room room) {
        try {
            return roomDAO.addRoom(room);
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public Room getRoomById(int roomId) {
        try {
            return roomDAO.getRoomById(roomId);
        } catch (SQLException e) {
            e.printStackTrace();
            return null;
        }
    }

    public List<Room> getAllRooms() {
        try {
            return roomDAO.getAllRooms();
        } catch (SQLException e) {
            e.printStackTrace();
            return null;
        }
    }

    public boolean updateRoom(Room room) {
        try {
            return roomDAO.updateRoom(room);
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean deleteRoom(int roomId) {
        try {
            return roomDAO.deleteRoom(roomId);
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}
