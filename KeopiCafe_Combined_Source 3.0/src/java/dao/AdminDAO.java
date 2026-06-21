package dao;

import java.sql.*;

public class AdminDAO {

    private String jdbcURL =
            "jdbc:mysql://localhost:3306/assignment";

    private String jdbcUsername =
            "root";

    private String jdbcPassword =
            "admin";

    public boolean validate(String username, String password) {

    try {

        System.out.println("===== LOGIN TEST =====");
        System.out.println("Input Username: " + username);
        System.out.println("Input Password: " + password);

        Class.forName("com.mysql.cj.jdbc.Driver");

        Connection con = DriverManager.getConnection(
                jdbcURL,
                jdbcUsername,
                jdbcPassword);

        System.out.println("DATABASE CONNECTED");

        String sql =
            "SELECT * FROM admin WHERE username=? AND password=?";

        PreparedStatement ps =
                con.prepareStatement(sql);

        ps.setString(1, username);
        ps.setString(2, password);

        ResultSet rs = ps.executeQuery();

        if(rs.next()) {

            System.out.println("USER FOUND");

            System.out.println(
                "DB Username = " +
                rs.getString("username"));

            System.out.println(
                "DB Password = " +
                rs.getString("password"));

            return true;

        } else {

            System.out.println("USER NOT FOUND");
        }

    } catch(Exception e) {

        e.printStackTrace();
    }

    return false;
}
}