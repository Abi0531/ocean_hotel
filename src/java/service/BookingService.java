package service;

import dao.BookingDAO;
import dao.RoomDAO;
import model.Booking;
import java.sql.SQLException;
import java.util.List;

public class BookingService {
    private BookingDAO bookingDAO;
    private RoomDAO roomDAO;
    private dao.ReservationDAO reservationDAO;

    public BookingService(BookingDAO bookingDAO, RoomDAO roomDAO, dao.ReservationDAO reservationDAO) {
        this.bookingDAO = bookingDAO;
        this.roomDAO = roomDAO;
        this.reservationDAO = reservationDAO;
    }

    public List<Booking> getAllBookings() throws SQLException {
        return bookingDAO.getAllBookings();
    }

    public Booking getBookingById(int id) throws SQLException {
        return bookingDAO.getBookingById(id);
    }

    public void updateBookingStatus(int id, String status) throws SQLException {
        bookingDAO.updateBookingStatus(id, status);

        // If status is complete, release the rooms associated with the related
        // reservation
        if ("complete".equalsIgnoreCase(status)) {
            Booking booking = bookingDAO.getBookingById(id);
            if (booking != null && booking.getReservationId() > 0) {
                List<Integer> roomIds = reservationDAO.getRoomIdsByReservationId(booking.getReservationId());
                if (roomIds != null) {
                    for (int roomId : roomIds) {
                        roomDAO.updateRoomStatus(roomId, "Available");
                    }
                }
            }
        }
    }

    public boolean deleteBooking(int id) throws SQLException {
        return bookingDAO.deleteBooking(id);
    }
}
