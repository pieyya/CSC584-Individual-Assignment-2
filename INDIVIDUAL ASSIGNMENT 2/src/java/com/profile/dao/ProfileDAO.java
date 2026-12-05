/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */


package com.profile.dao;

import com.profile.bean.ProfileBean;
import com.profile.util.DBConnection;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.util.List;
import java.util.ArrayList;
import java.sql.ResultSet;
import java.sql.Statement;

public class ProfileDAO {

    // Insert new student profile
    public boolean insertProfile(ProfileBean profile) {

        String sql = "INSERT INTO Profile "
                + "(studentID, name, programme, email, hobbies, introduction) "
                + "VALUES (?, ?, ?, ?, ?, ?)";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {

            statement.setString(1, profile.getStudentID());
            statement.setString(2, profile.getName());
            statement.setString(3, profile.getProgramme());
            statement.setString(4, profile.getEmail());
            statement.setString(5, profile.getHobbies());
            statement.setString(6, profile.getIntroduction());

            return statement.executeUpdate() > 0;

        } catch (SQLException e) {
            System.out.println("Error inserting profile: " + e.getMessage());
            return false;
        }
    }

    // Retrieve all student profiles
    public List<ProfileBean> getAllProfiles() {

        List<ProfileBean> profiles = new ArrayList<>();

        String sql = "SELECT * FROM Profile";

        try (Connection connection = DBConnection.getConnection();
             Statement statement = connection.createStatement();
             ResultSet result = statement.executeQuery(sql)) {

            while (result.next()) {

                ProfileBean profile = new ProfileBean();

                profile.setStudentID(result.getString("studentID"));
                profile.setName(result.getString("name"));
                profile.setProgramme(result.getString("programme"));
                profile.setEmail(result.getString("email"));
                profile.setHobbies(result.getString("hobbies"));
                profile.setIntroduction(result.getString("introduction"));

                profiles.add(profile);
            }

        } catch (SQLException e) {
            System.out.println("Error retrieving profiles: " + e.getMessage());
        }

        return profiles;
    }

    // Search student profile by Student ID
    public ProfileBean searchProfile(String studentID) {

        ProfileBean profile = null;

        String sql = "SELECT * FROM Profile WHERE studentID = ?";

        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {

            statement.setString(1, studentID);

            ResultSet result = statement.executeQuery();

            if (result.next()) {

                profile = new ProfileBean();

                profile.setStudentID(result.getString("studentID"));
                profile.setName(result.getString("name"));
                profile.setProgramme(result.getString("programme"));
                profile.setEmail(result.getString("email"));
                profile.setHobbies(result.getString("hobbies"));
                profile.setIntroduction(result.getString("introduction"));
            }

            result.close();

        } catch (SQLException e) {
            System.out.println("Error searching profile: " + e.getMessage());
        }

        return profile;
    }
}