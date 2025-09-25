<%@ page import="java.util.List" %>
<%@ page import="lk.example.app.core.model.Scheduler" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Transaction Scheduler</title>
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
            background-color: #e6f7ff;
            color: #333;
            font-weight: bold;
        }
        tr:nth-child(even) {
            background-color: #f9f9f9;
        }
        tr:hover {
            background-color: #f1f1f1;
        }

        td:first-child {
            color: #007bff;
            font-weight: bold;
        }
        .action-btn {
            background-color: #3b3bf1;
            color: white;
            border-radius: 10px;
            font-weight: bold;
            padding: 5px 10px;
            border: none;
            cursor: pointer;
            transition: background-color 0.3s ease;
            text-decoration: none;
        }
        .action-btn:hover {
            background-color: #28a745;

        }
    </style>
</head>
<body>
<div class="container">

    <a href="${pageContext.request.contextPath}/admin/index.jsp">Dashboard</a>

    <script>
        window.onload = function() {
            document.getElementById("myModal").style.display = "block";

            const urlParams = new URLSearchParams(window.location.search);

            window.history.replaceState({}, document.title, window.location.pathname);

        }
    </script>

    <h2>Transaction Manager</h2>

    <table>
        <thead>
        <tr>
            <th>GID</th>
            <th>From Account</th>
            <th>To Account</th>
            <th>Schedule Date</th>
            <th>Status</th>
            <th>Action</th>
        </tr>
        </thead>
        <tbody>
        <tr>

                <%
            List<Scheduler> schedulers = (List<Scheduler>) request.getAttribute("scheduler");

            if (schedulers != null) {
                for (lk.example.app.core.model.Scheduler scheduler : schedulers) {
        %>
        <tr>
            <td><%= scheduler.getId() %></td>
            <td><%= scheduler.getFromAccount() %></td>
            <td><%=scheduler.getToAccount() %></td>
            <td><%= scheduler.getOneTimeExecutionDate() %></td>
            <td><span class="<%= scheduler.isActive() ? "status-active" : "status-inactive" %>">
                        <%= scheduler.isActive() ? "ACTIVE" : "INACTIVE" %>
                    </span>
            </td>

            <td><a href="${pageContext.request.contextPath}/manage-scheduler?id=<%= scheduler.getId() %>"
                   class="action-btn <%= scheduler.isActive() ? "disable" : "" %>">
                <%= scheduler.isActive() ? "Disable" : "Enable" %>
            </a>&nbsp&nbsp

                <a href="${pageContext.request.contextPath}/remove-scheduler?id=<%= scheduler.getId() %>" class="action-btn">Delete</a>

            </td>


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