package dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import model.MenuItem;

public class MenuItemDAO {

    private final String jdbcURL =
            "jdbc:mysql://localhost:3306/assignment";

    private final String jdbcUsername =
            "root";

    private final String jdbcPassword =
            "admin";

    protected Connection getConnection() {

    Connection connection = null;

    try {

        System.out.println("STEP 1: Loading Driver");

        Class.forName("com.mysql.cj.jdbc.Driver");

        System.out.println("STEP 2: Connecting");

        connection =
                DriverManager.getConnection(
                        jdbcURL,
                        jdbcUsername,
                        jdbcPassword);

        System.out.println("STEP 3: SUCCESS");

    } catch (Exception e) {

        System.out.println("DATABASE FAILED");
        e.printStackTrace();
    }

    return connection;
}

    // CREATE
    public void insertMenuItem(MenuItem item)
            throws SQLException {

        String sql =
            "INSERT INTO menuItem "
            + "(name, category, description, price) "
            + "VALUES (?, ?, ?, ?)";

        try (Connection conn = getConnection();
             PreparedStatement ps =
                     conn.prepareStatement(sql)) {

            ps.setString(1,
                    item.getName());

            ps.setString(2,
                    item.getCategory());

            ps.setString(3,
                    item.getDescription());

            ps.setDouble(4,
                    item.getPrice());

            ps.executeUpdate();
        }
    }

    // READ ONE
    public MenuItem selectMenuItem(int id) {

        MenuItem item = null;

        String sql =
                "SELECT * FROM menuItem "
                + "WHERE item_id=?";

        try (Connection conn = getConnection();
             PreparedStatement ps =
                     conn.prepareStatement(sql)) {

            ps.setInt(1, id);

            ResultSet rs =
                    ps.executeQuery();

            if (rs.next()) {

                item =
                        new MenuItem(
                                rs.getInt("item_id"),
                                rs.getString("name"),
                                rs.getString("category"),
                                rs.getString("description"),
                                rs.getDouble("price"));
            }

        } catch (Exception e) {

            e.printStackTrace();
        }

        return item;
    }

    // READ ALL
    public List<MenuItem> selectAllMenuItems() {

        List<MenuItem> items =
                new ArrayList<>();

        String sql =
                "SELECT * FROM menuItem";

        try (Connection conn = getConnection();
             PreparedStatement ps =
                     conn.prepareStatement(sql);
             ResultSet rs =
                     ps.executeQuery()) {

            while (rs.next()) {

                items.add(
                        new MenuItem(
                                rs.getInt("item_id"),
                                rs.getString("name"),
                                rs.getString("category"),
                                rs.getString("description"),
                                rs.getDouble("price")));
            }

        } catch (Exception e) {

            e.printStackTrace();
        }

        return items;
    }

    // UPDATE
    public boolean updateMenuItem(MenuItem item)
            throws SQLException {

        boolean rowUpdated;

        String sql =
            "UPDATE menuItem "
            + "SET name=?, "
            + "category=?, "
            + "description=?, "
            + "price=? "
            + "WHERE item_id=?";

        try (Connection conn = getConnection();
             PreparedStatement ps =
                     conn.prepareStatement(sql)) {

            ps.setString(1,
                    item.getName());

            ps.setString(2,
                    item.getCategory());

            ps.setString(3,
                    item.getDescription());

            ps.setDouble(4,
                    item.getPrice());

            ps.setInt(5,
                    item.getItemId());

            rowUpdated =
                    ps.executeUpdate() > 0;
        }

        return rowUpdated;
    }

    // DELETE
    public boolean deleteMenuItem(int id)
            throws SQLException {

        boolean rowDeleted;

        String sql =
                "DELETE FROM menuItem "
                + "WHERE item_id=?";

        try (Connection conn = getConnection();
             PreparedStatement ps =
                     conn.prepareStatement(sql)) {

            ps.setInt(1, id);

            rowDeleted =
                    ps.executeUpdate() > 0;
        }

        return rowDeleted;
    }
}