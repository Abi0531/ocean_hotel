package service;

import dao.ReservationDAO;
import model.Reservation;
import java.sql.SQLException;
import java.util.List;

public class ReservationService {
    private ReservationDAO reservationDAO;
    private dao.RoomDAO roomDAO;

    public ReservationService(ReservationDAO reservationDAO, dao.RoomDAO roomDAO) {
        this.reservationDAO = reservationDAO;
        this.roomDAO = roomDAO;
    }

    public List<Reservation> getAllReservations() {
        try {
            return reservationDAO.getAllReservations();
        } catch (SQLException e) {
            e.printStackTrace();
            return null;
        }
    }

    public Reservation getReservationById(int id) {
        try {
            return reservationDAO.getReservationById(id);
        } catch (SQLException e) {
            e.printStackTrace();
            return null;
        }
    }

    public boolean updateReservationStatus(int id, String status) {
        try {
            reservationDAO.updateReservationStatus(id, status);

            // If the booking is completed, release the rooms
            if ("complete".equalsIgnoreCase(status) || "completed".equalsIgnoreCase(status)) {
                List<Integer> roomIds = reservationDAO.getRoomIdsByReservationId(id);
                if (roomIds != null) {
                    for (Integer roomId : roomIds) {
                        roomDAO.updateRoomStatus(roomId, "Available");
                    }
                }
            }
            return true;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean deleteReservation(int id) {
        try {
            reservationDAO.deleteReservation(id);
            return true;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}
