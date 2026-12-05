
package com.profile.util;

import java.sql.Connection;
import java.sql.SQLException;

public class TestConnection {

    public static void main(String[] args) {

        try (Connection connection = DBConnection.getConnection()) {

            if (connection != null) {
                System.out.println("CONNECTION TEST SUCCESSFUL!");
            } else {
                System.out.println("CONNECTION TEST FAILED!");
            }

        } catch (SQLException e) {
            System.out.println(e.getMessage());
        }
    }
}
