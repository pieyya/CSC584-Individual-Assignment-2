<%-- 
    Document   : profile
    Created on : Nov 13, 2026, 11:37:23 AM
    Author     : User
--%>


<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="com.profile.bean.ProfileBean" %>

<%
    ProfileBean profile = (ProfileBean) request.getAttribute("profile");
%>

<!DOCTYPE html>
<html>
<head>
    <title>My Profile</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

    <div class="container">
        <h1>My Personal Profile</h1>

        <div class="profile-info">

            <p><strong>Name:</strong>
                <%= profile.getName() %>
            </p>

            <p><strong>Student ID:</strong>
                <%= profile.getStudentID() %>
            </p>

            <p><strong>Programme:</strong>
                <%= profile.getProgramme() %>
            </p>

            <p><strong>Email:</strong>
                <%= profile.getEmail() %>
            </p>

            <p><strong>Hobbies:</strong>
                <%= profile.getHobbies() %>
            </p>

            <p><strong>Self-Introduction:</strong>
                <%= profile.getIntroduction() %>
            </p>

        </div>

        <a href="index.html">Back to Form</a>
        <br><br>
        <a href="viewProfiles.jsp">View All Profiles</a>

    </div>

</body>
</html>
