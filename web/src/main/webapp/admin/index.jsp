<%@ page import="java.util.Date" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="java.math.BigDecimal" %>

<%--
  Created by IntelliJ IDEA.
  User: Hasitha
  Date: 7/15/2025
  Time: 12:37 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Administrator Dashboard</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f0f2f5;
            display: flex;
            min-height: 100vh;
        }

        /* Left Sidebar Styles */
        .sidebar {
            width: 250px;
            background-color: #2c3e50;
            color: #ecf0f1;
            padding: 20px;
            box-shadow: 2px 0 5px rgba(0, 0, 0, 0.1);
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }

        .sidebar h2 {
            color: #ecf0f1;
            margin-top: 0;
            margin-bottom: 30px;
            font-size: 24px;
            text-align: center;
        }

        .sidebar ul {
            list-style: none;
            padding: 0;
            margin: 0;
        }

        .sidebar ul li {
            margin-bottom: 15px;
        }

        .sidebar ul li a {
            color: #ecf0f1;
            text-decoration: none;
            font-size: 18px;
            padding: 10px 15px;
            display: block;
            border-radius: 5px;
            transition: background-color 0.3s ease;
        }

        .sidebar ul li a:hover {
            background-color: #34495e;
        }

        .sidebar .welcome-message {
            margin-top: auto;
            text-align: center;
            padding-top: 20px;
            border-top: 1px solid #34495e;
        }

        .sidebar .welcome-message p {
            margin: 5px 0;
            font-size: 16px;
            color: #bdc3c7;
        }

        .sidebar .logout-button {
            display: block;
            width: calc(100% - 30px);
            padding: 10px;
            background-color: #e74c3c;
            color: white;
            text-align: center;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            text-decoration: none;
            font-size: 16px;
            margin: 15px auto 0 auto;
            transition: background-color 0.3s ease;
        }

        .sidebar .logout-button:hover {
            background-color: #c0392b;
        }

        /* Main Content Area Styles */
        .main-content {
            flex-grow: 1;
            padding: 20px 40px;
        }

        .header-section {
            background-color: #ffffff;
            border-radius: 8px;
            padding: 25px;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
            margin-bottom: 20px;
        }

        .header-section h1 {
            color: #333;
            margin-top: 0;
            margin-bottom: 10px;
            font-size: 28px;
        }

        /* New styles for info boxes */

        .info-boxes {
            display: flex;
            justify-content: space-between;
            gap: 20px;
            margin-top: 20px;
            flex-wrap: wrap;
        }

        .info-box {
            background: linear-gradient(135deg, #ffffff 0%, #f8f9fa 100%);
            border: 1px solid #e0e0e0;
            border-radius: 12px;
            padding: 25px;
            text-align: center;
            flex: 1;
            min-width: 250px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            position: relative;
            overflow: hidden;
        }

        .info-box:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.15);
        }

        .info-box::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(90deg, #007bff, #0056b3);
            border-radius: 12px 12px 0 0;
        }

        .info-box.total-balance::before {
            background: linear-gradient(90deg, #28a745, #20c997);
        }

        .info-box.scheduled-funds::before {
            background: linear-gradient(90deg, #ffc107, #fd7e14);
        }

        .icon-container {
            width: 60px;
            height: 60px;
            margin: 0 auto 15px;
            background: linear-gradient(135deg, #007bff, #0056b3);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            box-shadow: 0 4px 12px rgba(0, 123, 255, 0.3);
        }

        .total-balance .icon-container {
            background: linear-gradient(135deg, #28a745, #20c997);
            box-shadow: 0 4px 12px rgba(40, 167, 69, 0.3);
        }

        .scheduled-funds .icon-container {
            background: linear-gradient(135deg, #ffc107, #fd7e14);
            box-shadow: 0 4px 12px rgba(255, 193, 7, 0.3);
        }

        .icon-container svg {
            width: 28px;
            height: 28px;
            fill: white;
        }

        .info-box h3 {
            margin: 0 0 10px 0;
            color: #2c3e50;
            font-size: 16px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .info-box p {
            font-size: 28px;
            font-weight: 700;
            color: #007bff;
            margin: 0;
            text-shadow: 0 1px 2px rgba(0, 0, 0, 0.1);
        }

        .info-box.total-balance p {
            color: #28a745;
        }

        .info-box.scheduled-funds p {
            color: #ffc107;
        }

        .info-label {
            font-size: 12px;
            color: #6c757d;
            margin-top: 5px;
            font-weight: 500;
        }

        /* Responsive design */
        @media (max-width: 768px) {
            .info-boxes {
                flex-direction: column;
                gap: 15px;
            }

            .info-box {
                min-width: unset;
            }
        }

        .panel-grid {
            display: grid;
            grid-template-columns: 2fr 1fr;
            gap: 20px;
        }

        .panel {
            background-color: #ffffff;
            border-radius: 8px;
            padding: 25px;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
        }

        .panel h2 {
            color: #3498db;
            border-bottom: 2px solid #ecf0f1;
            padding-bottom: 10px;
            margin-top: 0;
            margin-bottom: 20px;
            font-size: 22px;
        }

        label {
            display: block;
            margin-bottom: 8px;
            color: #555;
            font-weight: bold;
        }

        input[type="text"],
        input[type="email"],
        input[type="password"],
        input[type="number"] {
            width: calc(100% - 20px);
            padding: 10px;
            margin-bottom: 20px;
            border: 1px solid #ccc;
            border-radius: 4px;
            box-sizing: border-box;
        }

        button[type="submit"] {
            background-color: #2ecc71;
            color: white;
            padding: 12px 20px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            width: 100%;
            font-size: 16px;
            transition: background-color 0.3s ease;
        }

        button[type="submit"]:hover {
            background-color: #27ae60;
        }

        hr {
            border: 0;
            border-top: 1px solid #eee;
            margin: 30px 0;
        }

        h4 {
            color: #333;
            margin-top: 30px;
            margin-bottom: 15px;
        }

        .m {
            display: inline-block;
            padding: 10px 20px;
            background-color: #3498db;
            color: #fff;
            text-decoration: none;
            border-radius: 8px;
            font-weight: 500;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            transition: all 0.3s ease-in-out;
            margin-right: 10px;
            margin-bottom: 10px;
        }

        .m:hover {
            background-color: #2980b9;
            color: #fff;
            transform: translateY(-2px);
            box-shadow: 0 6px 12px rgba(0, 0, 0, 0.15);
        }

        /* Alert Modal Styles (as provided, just ensuring it looks good) */
        .modal {
            display: none;
            position: fixed;
            z-index: 9999;
            left: 0;
            top: 0;
            width: 100%;
            height: 100%;
            overflow: auto;
            background-color: rgba(0,0,0,0.4);
        }

        .modal-content {
            background-color: #679add;
            margin: 15% auto;
            padding: 30px;
            border: 1px solid #ddd;
            width: 400px;
            text-align: center;
            border-radius: 8px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.3);
        }

        .close-btn {
            background-color: #3498db;
            color: #fff;
            padding: 10px 20px;
            border: none;
            cursor: pointer;
            margin-top: 20px;
            border-radius: 5px;
            transition: background-color 0.3s ease;
        }
        .close-btn:hover {
            background-color: #2980b9;
        }

    </style>
</head>
<body>

<jsp:include page="/admin-view" />

<%
    lk.example.app.core.model.User user = (lk.example.app.core.model.User) session.getAttribute("user");

%>

<div class="sidebar">
    <div>
        <h2>My Bank</h2>
        <ul>
            <li><a href="${pageContext.request.contextPath}/admin/index.jsp">Dashboard</a></li>
            <li><a href="${pageContext.request.contextPath}/load-schedulers">Fund Scheduling</a></li>
            <li><a href="${pageContext.request.contextPath}/report-servlet?action=all_transactions">View Reports & Invoices</a></li>
            <li><a href="<%= request.getContextPath() %>/load-users">Manage Users</a></li>
            <li><a href="#rate">System Configuration</a></li>
        </ul>
    </div>
    <div class="welcome-message">
        <p>Welcome, <%= (user != null) ? user.getName() : "Guest" %></p>
        <a href="${pageContext.request.contextPath}/logout" class="logout-button">Logout</a>
    </div>
</div>

<div class="main-content">
    <div class="header-section">
        <h1>Administrator Dashboard</h1>

        <%
            Date now = new Date();
            SimpleDateFormat formatter = new SimpleDateFormat("yyyy-MM-dd hh:mm a");
            String formattedDate = formatter.format(now);
        %>

        <p>Last updated: <%= formattedDate %></p>

        <%
            Long userCount = (Long) session.getAttribute("userCount");
            Long schedulerCount = (Long) session.getAttribute("schedulerCount");
            Double totalAmount = (Double) session.getAttribute("totalAmount");
        %>


        <div class="info-boxes">
            <div class="info-box user-count">
                <div class="icon-container">
                    <svg viewBox="0 0 24 24">
                        <path d="M12 12c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm0 2c-2.67 0-8 1.34-8 4v2h16v-2c0-2.66-5.33-4-8-4z"/>
                    </svg>
                </div>
                <h3>Total Users</h3>
                <p><%= userCount %></p>
                <div class="info-label">Active Members</div>
            </div>

            <div class="info-box total-balance">
                <div class="icon-container">
                    <svg viewBox="0 0 24 24">
                        <path d="M11.8 10.9c-2.27-.59-3-1.2-3-2.15 0-1.09 1.01-1.85 2.7-1.85 1.78 0 2.44.85 2.5 2.1h2.21c-.07-1.72-1.12-3.3-3.21-3.81V3h-3v2.16c-1.94.42-3.5 1.68-3.5 3.61 0 2.31 1.91 3.46 4.7 4.13 2.5.6 3 1.48 3 2.41 0 .69-.49 1.79-2.7 1.79-2.06 0-2.87-.92-2.98-2.1h-2.2c.12 2.19 1.76 3.42 3.68 3.83V21h3v-2.15c1.95-.37 3.5-1.5 3.5-3.55 0-2.84-2.43-3.81-4.7-4.4z"/>
                    </svg>
                </div>
                <h3>Total Bank Balance</h3>
                <p>LKR <%= String.format("%,.3f", totalAmount) %></p>
                <div class="info-label">Current Balance</div>
            </div>

            <div class="info-box scheduled-funds">
                <div class="icon-container">
                    <svg viewBox="0 0 24 24">
                        <path d="M9 11H7v6h2v-6zm4 0h-2v6h2v-6zm4 0h-2v6h2v-6zm2.5-9H18V0h-2v2H8V0H6v2H4.5C3.67 2 3 2.67 3 3.5v15C3 19.33 3.67 20 4.5 20h15c.83 0 1.5-.67 1.5-1.5v-15C21 2.67 20.33 2 19.5 2zm-1 16h-13V7h13v11z"/>
                    </svg>
                </div>
                <h3>Scheduled Funds</h3>
                <p><%= schedulerCount %></p>
                <div class="info-label">Pending Transfers</div>
            </div>
        </div>

    </div>

    <%
        String message = request.getParameter("message");
        if (message != null) {
    %>
    <script>
        window.onload = function() {
            document.getElementById("myModal").style.display = "block";

            const urlParams = new URLSearchParams(window.location.search);
            if (urlParams.has('message')) {
                document.getElementById("myModal").style.display = "block";
                window.history.replaceState({}, document.title, window.location.pathname);
            }
        }

        function closeModal() {
            document.getElementById("myModal").style.display = "none";
        }
    </script>
    <%
        }
    %>

    <div id="myModal" class="modal">
        <div class="modal-content">
            <h2> Bank Info</h2>
            <p><%= message %></p>
            <button class="close-btn" onclick="closeModal()">OK</button>
        </div>
    </div>

    <div class="panel-grid">
        <div class="panel">
            <h2>Register New Customer and Account</h2>
            <form action="${pageContext.request.contextPath}/register" method="POST">
                <label for="name">Full Name:</label>
                <input type="text" id="name" name="name" required>

                <label for="email">Email Address:</label>
                <input type="email" id="email" name="email" required>

                <label for="contact">Mobile Number:</label>
                <input type="text" id="contact" name="contact" required>

                <label for="nic">NIC Number:</label>
                <input type="text" id="nic" name="nic" required>

                <label for="password">User Password:</label>
                <input type="password" id="password" name="password" required>

                <button type="submit">Create Customer Account</button>
            </form>
            <hr/>
            <h4>More configurations</h4>
            <a href="<%= request.getContextPath() %>/load-users" class="m">User details</a>
            <a href="<%= request.getContextPath() %>/report-servlet?action=all_transactions" class="m">Reports</a>
            <a href="tsManager.jsp" class="m">Fund scheduler</a>
        </div>

        <div class="panel">
            <div>
                <h2>Direct Fund Transfer</h2>
                <form action="${pageContext.request.contextPath}/transfer" method="POST">
                    <label for="sourceAccountNo">Source Account:</label>
                    <input type="text" id="sourceAccountNo" name="sourceAccountNo" required>

                    <label for="destinationAccountNo">Destination Account:</label>
                    <input type="text" id="destinationAccountNo" name="destinationAccountNo" required>

                    <label for="amount">Transfer Amount (LKR):</label>
                    <input type="number" id="amount" name="amount" required>

                    <button type="submit">Process Transfer</button>
                </form>
            </div>

            <hr>

            <div id="rate">
                <h2>General Configuration</h2>
                <form action="${pageContext.request.contextPath}/settings" method="POST">
                    <label for="interestRate">New Interest Rate (e.g., 0.05 for 5%):</label>
                    <input type="text" id="interestRate" name="interestRate" required>

                    <button type="submit">Update System Rate</button>
                </form>
            </div>
        </div>
    </div>
</div>

</body>
</html>