package dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import model.Reservation;

public class ReservationDAO {
    private String jdbcURL = "jdbc:mysql://localhost:3306/assignment";
    private String jdbcUsername = "root";
    private String jdbcPassword = "admin";

    // UPDATED: Now throws SQLException instead of returning null if connection fails
    protected Connection getConnection() throws SQLException {
        Connection connection = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            connection = DriverManager.getConnection(jdbcURL, jdbcUsername, jdbcPassword);
            System.out.println(">>> SAMBUNGAN DATABASE BERJAYA! <<<");
        } catch (ClassNotFoundException e) {
            System.err.println(">>> RALAT: Driver MySQL tidak dijumpai! <<<");
            throw new SQLException("MySQL Driver not found. Please ensure mysql-connector.jar is in WEB-INF/lib", e);
        }
        return connection;
    }

    public void insertReservation(Reservation res) throws SQLException {
        String sql = "INSERT INTO reservation (customer_name, email, phone, res_date, res_time, num_guests, status) VALUES (?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = getConnection(); PreparedStatement statement = conn.prepareStatement(sql)) {
            statement.setString(1, res.getCustomerName());
            statement.setString(2, res.getEmail());
            statement.setString(3, res.getPhone());
            statement.setString(4, res.getResDate());
            statement.setString(5, res.getResTime());
            statement.setInt(6, res.getNumGuests());
            statement.setString(7, res.getStatus());
            statement.executeUpdate();
        }
    }

    public List<Reservation> selectAllReservations() {
        List<Reservation> reservations = new ArrayList<>();
        String sql = "SELECT * FROM reservation ORDER BY res_date DESC, res_time DESC";
        try (Connection conn = getConnection(); 
             PreparedStatement statement = conn.prepareStatement(sql); 
             ResultSet rs = statement.executeQuery()) {
            while (rs.next()) {
                int id = rs.getInt("reservation_id");
                String name = rs.getString("customer_name");
                String email = rs.getString("email");
                String phone = rs.getString("phone");
                String date = rs.getString("res_date");
                String time = rs.getString("res_time");
                int guests = rs.getInt("num_guests");
                String status = rs.getString("status");
                reservations.add(new Reservation(id, name, email, phone, date, time, guests, status));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return reservations;
    }

    public boolean updateReservationStatus(int id, String status) throws SQLException {
        boolean rowUpdated;
        String sql = "UPDATE reservation SET status = ? WHERE reservation_id = ?";
        try (Connection conn = getConnection(); PreparedStatement statement = conn.prepareStatement(sql)) {
            statement.setString(1, status);
            statement.setInt(2, id);
            rowUpdated = statement.executeUpdate() > 0;
        }
        return rowUpdated;
    }

    public boolean deleteReservation(int id) throws SQLException {
        boolean rowDeleted;
        String sql = "DELETE FROM reservation WHERE reservation_id = ?";
        try (Connection conn = getConnection(); PreparedStatement statement = conn.prepareStatement(sql)) {
            statement.setInt(1, id);
            rowDeleted = statement.executeUpdate() > 0;
        }
        return rowDeleted;
    }
}
