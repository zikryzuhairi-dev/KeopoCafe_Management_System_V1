package dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import model.Membership;

public class MembershipDAO {

    private final String jdbcURL = "jdbc:mysql://localhost:3306/assignment";
    private final String jdbcUsername = "root";
    private final String jdbcPassword = "admin";

    protected Connection getConnection() throws SQLException {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new SQLException("MySQL Driver not found", e);
        }

        return DriverManager.getConnection(jdbcURL, jdbcUsername, jdbcPassword);
    }

    public void insertMembership(Membership member) throws SQLException {
        String sql = "INSERT INTO membership (user_id, full_name, email, phone, points, status) VALUES (?, ?, ?, ?, ?, ?)";

        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, member.getUserId());
            ps.setString(2, member.getFullName());
            ps.setString(3, member.getEmail());
            ps.setString(4, member.getPhone());
            ps.setInt(5, member.getPoints());
            ps.setString(6, member.getStatus());
            ps.executeUpdate();
        }
    }

    public Membership selectMembership(int id) {
        Membership member = null;
        String sql = "SELECT * FROM membership WHERE membership_id=?";

        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    member = mapRow(rs);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return member;
    }

    public List<Membership> selectAllMemberships() {
        List<Membership> members = new ArrayList<>();
        String sql = "SELECT * FROM membership ORDER BY registered_at DESC";

        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                members.add(mapRow(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return members;
    }

    public List<Membership> searchMemberships(String keyword) {
        List<Membership> members = new ArrayList<>();
        String sql = "SELECT * FROM membership WHERE full_name LIKE ? OR email LIKE ? ORDER BY registered_at DESC";

        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            String search = "%" + keyword + "%";
            ps.setString(1, search);
            ps.setString(2, search);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    members.add(mapRow(rs));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return members;
    }

    public boolean updateMembership(Membership member) throws SQLException {
        String sql = "UPDATE membership SET full_name=?, email=?, phone=?, points=?, status=? WHERE membership_id=?";

        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, member.getFullName());
            ps.setString(2, member.getEmail());
            ps.setString(3, member.getPhone());
            ps.setInt(4, member.getPoints());
            ps.setString(5, member.getStatus());
            ps.setInt(6, member.getMembershipId());
            return ps.executeUpdate() > 0;
        }
    }

    public boolean deleteMembership(int id) throws SQLException {
        String sql = "DELETE FROM membership WHERE membership_id=?";

        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        }
    }

    private Membership mapRow(ResultSet rs) throws SQLException {
        Membership member = new Membership();
        member.setMembershipId(rs.getInt("membership_id"));
        member.setUserId(rs.getInt("user_id"));
        member.setFullName(rs.getString("full_name"));
        member.setEmail(rs.getString("email"));
        member.setPhone(rs.getString("phone"));
        member.setPoints(rs.getInt("points"));
        member.setStatus(rs.getString("status"));
        member.setRegisteredAt(rs.getString("registered_at"));
        return member;
    }
}
