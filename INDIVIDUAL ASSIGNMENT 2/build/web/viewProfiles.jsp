<%-- 
    Document   : viewProfiles
    Created on : Dec 5, 2026, 2:35:00 PM
    Author     : User
--%>


<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="com.profile.bean.ProfileBean" %>
<%@ page import="com.profile.dao.ProfileDAO" %>
<%@ page import="java.util.List" %>

<%
    ProfileDAO dao = new ProfileDAO();
    List<ProfileBean> profiles = dao.getAllProfiles();
%>

<!DOCTYPE html>
<html>
<head>
    <title>All Student Profiles</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

    <div class="container profiles-container">
        <h1>All Student Profiles</h1>

        <% if (profiles.isEmpty()) { %>

            <p>No student profiles found.</p>

        <% } else { %>

            <div class="table-wrapper">
              <table class="profiles-table">
                <tr>
                    <th>Student ID</th>
                    <th>Name</th>
                    <th>Programme</th>
                    <th>Email</th>
                    <th>Hobbies</th>
                    <th>Introduction</th>
                </tr>

                <% for (ProfileBean profile : profiles) { %>

                <tr>
                    <td><%= profile.getStudentID() %></td>
                    <td><%= profile.getName() %></td>
                    <td><%= profile.getProgramme() %></td>
                    <td><%= profile.getEmail() %></td>
                    <td><%= profile.getHobbies() %></td>
                    <td><%= profile.getIntroduction() %></td>
                </tr>

                <% } %>

                </table>
            </div>

        <% } %>

        <br>
        <a href="index.html">Back to Form</a>

    </div>

</body>
</html>
