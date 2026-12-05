
package com.profile.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {

    private static final String URL =
        "jdbc:derby://localhost:1527/SPMDB";

    private static final String USER = "app";
    private static final String PASSWORD = "app";

    public static Connection getConnection() {
        Connection connection = null;

        try {
            Class.forName("org.apache.derby.jdbc.ClientDriver");

            connection = DriverManager.getConnection(
                URL, USER, PASSWORD
            );

            System.out.println("Database connected successfully!");

        } catch (ClassNotFoundException e) {
            System.out.println("Derby Driver not found: " 
                + e.getMessage());

        } catch (SQLException e) {
            System.out.println("Database connection failed: " 
                + e.getMessage());
        }

        return connection;
    }
}
