package com.taran;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {

    public static Connection getConnection() {
        Connection con = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/gcet_events",
                System.getenv("DB_USER"),
                System.getenv("DB_PASSWORD")
            );

        } catch (Exception e) {
            e.printStackTrace();
        }

        return con;
    }
}
