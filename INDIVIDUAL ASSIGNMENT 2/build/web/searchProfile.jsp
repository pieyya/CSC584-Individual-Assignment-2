<%-- 
    Document   : searchProfile
    Created on : Dec 5, 2026, 2:35:37 PM
    Author     : User
--%>


<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="com.profile.bean.ProfileBean" %>
<%@ page import="com.profile.dao.ProfileDAO" %>

<%
    ProfileBean profile = null;
    String studentID = request.getParameter("studentID");

    if (studentID != null && !studentID.trim().isEmpty()) {
        ProfileDAO dao = new ProfileDAO();
        profile = dao.searchProfile(studentID);
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Search Student Profile</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

    <div class="container">

        <h1>Search Student Profile</h1>

        <form action="searchProfile.jsp" method="get">

            <label>Enter Student ID:</label>
            <input type="text" name="studentID" required>

            <button type="submit">Search</button>

        </form>

        <% if (studentID != null && !studentID.trim().isEmpty()) { %>

            <% if (profile != null) { %>

                <h2>Profile Found</h2>

                <p><strong>Student ID:</strong> <%= profile.getStudentID() %></p>
                <p><strong>Name:</strong> <%= profile.getName() %></p>
                <p><strong>Programme:</strong> <%= profile.getProgramme() %></p>
                <p><strong>Email:</strong> <%= profile.getEmail() %></p>
                <p><strong>Hobbies:</strong> <%= profile.getHobbies() %></p>
                <p><strong>Introduction:</strong> <%= profile.getIntroduction() %></p>

            <% } else { %>

                <p>No profile found for Student ID: <%= studentID %></p>

            <% } %>

        <% } %>

        <br>
        <a href="index.html">Back to Form</a>
        <br><br>
        <a href="viewProfiles.jsp">View All Profiles</a>

    </div>

</body>
</html>
