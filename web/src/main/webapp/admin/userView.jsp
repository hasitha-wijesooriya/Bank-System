<%@ page import="lk.example.app.core.model.User" %>
<%@ page import="java.util.List" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>User Details Design</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 20px;
            background-color: #f4f4f4;
        }
        .container {
            width: 90%;
            margin: auto;
            background-color: #fff;
            padding: 20px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            border-radius: 8px;
        }
        h2 {
            color: #333;
            text-align: center;
            margin-bottom: 25px;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin: 20px 0;
            font-size: 0.9em;
        }
        th, td {
            border: 1px solid #ddd;
            padding: 10px;
            text-align: left;
        }
        th {
            background-color: #e6f7ff; /* Light blue header */
            color: #333;
            font-weight: bold;
        }
        tr:nth-child(even) {
            background-color: #f9f9f9; /* Zebra striping */
        }
        tr:hover {
            background-color: #f1f1f1; /* Hover effect */
        }
        /* Styling for the NIC column based on the image */
        td:first-child {
            color: #007bff; /* Blue for NIC */
            font-weight: bold;
        }
    </style>
</head>
<body>
<div class="container">

    <a href="${pageContext.request.contextPath}/admin/index.jsp">Dashboard</a>

    <h2>User Details View</h2>

    <table>
        <thead>
        <tr>
            <th>NIC</th>
            <th>CONTACT</th>
            <th>EMAIL</th>
            <th>NAME</th>
            <th>REGISTRATION DATE</th>
            <th>USER ROLE</th>
            <th>VERIFIED</th>
        </tr>
        </thead>
        <tbody>

        <%
            List<lk.example.app.core.model.User> users = (List<User>) request.getAttribute("users");

            if (users != null) {
                for (lk.example.app.core.model.User user : users) {
        %>
        <tr>
            <td><%= user.getNic() %></td>
            <td><%= user.getName() %></td>
            <td><%= user.getEmail() %></td>
            <td><%= user.getContact() %></td>
            <td><%= user.getRegistrationDate() %></td>
            <td><%= user.getUserRole() %></td>
            <td><%= user.isVerified() %></td>
        </tr>
        <%
                }
            }
        %>

        </tbody>
    </table>
</div>
</body>
</html>