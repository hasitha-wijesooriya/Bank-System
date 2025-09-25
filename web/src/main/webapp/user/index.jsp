<%@ page import="lk.example.app.core.model.User" %>
<%@ page import="lk.example.app.core.model.Account" %>
<%@ page import="lk.example.app.core.model.Scheduler" %>
<%@ page import="java.util.List" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>

<%
    User user = (User) session.getAttribute("user");
    Account account = (Account) session.getAttribute("account");
    if (user == null || account == null) {
        response.sendRedirect("index.jsp");
        return;
    }
%>

<html>
<head>
    <meta charset="UTF-8">
    <title>User Banking Console</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
            background-color: #f0f2f5; /* Light gray background */
            display: flex;
            min-height: 100vh;
        }
        .sidebar {
            width: 250px;
            background-color: #2c3e50; /* Dark blue-gray */
            color: white;
            padding: 20px 0;
            box-shadow: 2px 0 5px rgba(0,0,0,0.2);
            display: flex;
            flex-direction: column;
            justify-content: space-between; /* Push logout to bottom */
        }
        .sidebar-header {
            text-align: center;
            padding-bottom: 20px;
            border-bottom: 1px solid #4a627a;
        }
        .sidebar-header h2 {
            margin: 0;
            font-size: 1.5em;
            color: #ecf0f1; /* Light gray for title */
        }
        .nav-menu {
            list-style: none;
            padding: 0;
            margin-top: 20px;
            flex-grow: 1; /* Allows menu to take available space */
        }
        .nav-menu li {
            margin-bottom: 5px;
        }
        .nav-menu a {
            display: block;
            padding: 12px 20px;
            color: #ecf0f1;
            text-decoration: none;
            transition: background-color 0.3s ease, color 0.3s ease;
            font-size: 1.05em;
        }
        .nav-menu a:hover, .nav-menu a.active {
            background-color: #34495e; /* Slightly lighter dark blue-gray */
            color: #3498db; /* Blue highlight */
            border-left: 5px solid #3498db;
            padding-left: 15px; /* Adjust for border */
        }
        .user-info {
            padding: 20px;
            text-align: center;
            border-top: 1px solid #4a627a;
            font-size: 0.9em;
        }
        .user-info p {
            margin: 5px 0;
        }
        .user-info a {
            color: #3498db;
            text-decoration: none;
            padding: 5px 10px;
            border: 1px solid #3498db;
            border-radius: 5px;
            transition: background-color 0.3s ease, color 0.3s ease;

        }
        .user-info a:hover {
            background-color: #3498db;
            color: white;
        }

        .main-content {
            flex-grow: 1;
            padding: 30px;
            background-color: #f0f2f5;
        }
        .feature-section {
            background-color: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
            margin-bottom: 25px;
            display: none; /* Hidden by default */
        }
        .feature-section.active {
            display: block; /* Show active section */
        }
        .feature-section h2 {
            color: #34495e;
            margin-top: 0;
            margin-bottom: 25px;
            font-size: 1.8em;
            border-bottom: 2px solid #eee;
            padding-bottom: 10px;
        }

        /* Form Styling */
        .form-group {
            margin-bottom: 20px;
        }
        .form-group label {
            display: block;
            margin-bottom: 8px;
            font-weight: bold;
            color: #555;
        }
        .form-group input[type="text"],
        .form-group input[type="number"],
        .form-group input[type="datetime-local"],
        .form-group input[type="time"],
        .form-group select {
            width: calc(100% - 22px); /* Account for padding and border */
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 5px;
            font-size: 1em;
        }
        .form-group input[type="submit"],
        .btn {
            background-color: #28a745; /* Green for action buttons */
            color: white;
            padding: 12px 25px;
            border: none;
            border-radius: 5px;
            font-size: 1.1em;
            cursor: pointer;
            transition: background-color 0.3s ease;
            margin-right: 10px;
        }
        .btn:hover {
            background-color: #218838; /* Darker green on hover */
        }
        .btn-secondary {
            background-color: #6c757d; /* Gray for secondary actions */
        }
        .btn-secondary:hover {
            background-color: #5a6268;
        }

        /* Current Balance */
        .balance-display {
            text-align: center;
            padding: 40px;
            background-color: #eaf7ff; /* Light blue background */
            border-radius: 8px;
            border: 1px solid #cceeff;
            margin-top: 20px;
        }
        .balance-display h3 {
            color: #3498db;
            font-size: 1.5em;
            margin-bottom: 15px;
        }
        .balance-amount {
            font-size: 3em;
            font-weight: bold;
            color: #28a745; /* Green for balance amount */
            margin-bottom: 10px;
        }
        .balance-last-updated {
            font-size: 0.9em;
            color: #777;
        }

        /* Invoice & Log History Tables */
        .data-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }
        .data-table th, .data-table td {
            border: 1px solid #e0e0e0;
            padding: 12px;
            text-align: left;
            font-size: 0.95em;
        }
        .data-table th {
            background-color: #f8f8f8;
            color: #333;
            font-weight: bold;
        }
        .data-table tr:nth-child(even) {
            background-color: #fbfbfb;
        }
        .data-table tr:hover {
            background-color: #f0f0f0;
        }
        .invoice-actions .btn {
            padding: 8px 15px;
            font-size: 0.9em;
        }

        /*alert model*/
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
            background-color: #fff;
            margin: 15% auto;
            padding: 20px;
            border: 1px solid #888;
            width: 400px;
            text-align: center;
            border-radius: 8px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.3);
        }

        .close-btn {
            background-color: #007BFF;
            color: #fff;
            padding: 10px 20px;
            border: none;
            cursor: pointer;
            margin-top: 15px;
            border-radius: 5px;
        }

        .status-active {
            color: white;
            background-color: #28a745; /* green */
            padding: 5px 10px;
            border-radius: 8px;
            font-weight: bold;
        }

        .status-inactive {
            color: white;
            background-color: #dc3545; /* red */
            padding: 5px 10px;
            border-radius: 8px;
            font-weight: bold;
        }


        .status-completed { background-color: #28a745; } /* Green */
        .status-pending { background-color: #ffc107; color: #333; } /* Yellow */
        .status-failed { background-color: #dc3545; } /* Red */
        .status-scheduled { background-color: #17a2b8; } /* Teal */

    </style>
</head>
<body>

<jsp:include page="/load-schedulers" />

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

<div class="sidebar">
    <div>
        <div class="sidebar-header">
            <h2>My Bank</h2>
        </div>
        <ul class="nav-menu">
            <li><a href="#" data-feature="currentBalance" class="active">Current Balance</a></li>
            <li><a href="#" data-feature="fundTransfer">Fund Transfer</a></li>
            <li><a href="#" data-feature="fundScheduling">Fund Scheduling</a></li>
            <li><a href="#" data-feature="invoiceView">Invoice & View</a></li>

        </ul>
    </div>
    <div class="user-info">

                <%
        lk.example.app.core.model.User user1 = (lk.example.app.core.model.User) session.getAttribute("user");
    %>

                <% if (user != null) { %>
        <p>Welcome,<strong id="loggedInUsername"><%= user1.getName() %></strong></p><br/>
        <% } %>

        <a href="${pageContext.request.contextPath}/logout" id="logoutBtn">Logout</a>
    </div>
</div>

<div class="main-content">
    <div id="currentBalance" class="feature-section active">
        <h2>Current Balance</h2>
        <div class="balance-display">
            <h3>Your Available Balance</h3>

            <%
                lk.example.app.core.model.Account account1 = (lk.example.app.core.model.Account) session.getAttribute("account");
            %>

            <% if (user != null) { %>
            <div class="balance-amount">LKR <%= String.format("%,.2f", account.getBalance()) %></div>
            <% } %>

            <p class="balance-last-updated">Last updated: <%= new java.util.Date() %></p>
        </div>
    </div>

    <div id="fundTransfer" class="feature-section">
        <h2>Fund Transfer</h2>
        <form action="${pageContext.request.contextPath}/userTransfer" method="POST">
            <div class="form-group">
                <label for="sourceAccountNo">From Account:</label>
                <input type="text" id="sourceAccountNo" value="<%= String.valueOf(account1.getAccountNo()) %>" name="sourceAccountNo" placeholder="Recipient Account Number" readonly required>

            </div>
            <div class="form-group">
                <label for="destinationAccountNo">To Account Number:</label>
                <input type="text" id="destinationAccountNo" name="destinationAccountNo" placeholder="Recipient Account Number" required>
            </div>
            <div class="form-group">
                <label for="amount">Transfer Amount (LKR):</label>
                <input type="number" id="amount" name="amount" placeholder="e.g., 5000.00" step="0.01" min="0.01" required>
            </div>

            <button type="submit" class="btn">Transfer Funds</button>
            <button type="reset" class="btn btn-secondary">Clear</button>

        </form>
    </div>

    <div id="fundScheduling" class="feature-section">
        <h2>Fund Scheduling</h2>
        <form action="${pageContext.request.contextPath}/scheduler-transaction" method="POST">
            <div class="form-group">
                <label for="sourceAccountNo">From Account:</label>
                <input type="text" id="sourceAccountNo"  value="<%= String.valueOf(account1.getAccountNo()) %>" name="sourceAccountNo" placeholder="Recipient Account Number" readonly required>
            </div>
            <div class="form-group">
                <label for="toAccountSchedule">To Account Number:</label>
                <input type="text" id="toAccountSchedule" name="toAccountSchedule" placeholder="Recipient Account Number" required>
            </div>
            <div class="form-group">
                <label for="amountSchedule">Amount:</label>
                <input type="number" id="amountSchedule" name="amountSchedule" placeholder="e.g., 10000.00" step="0.01" min="0.01" required>
            </div>
            <div class="form-group">
                <label for="one_time_date">Schedule Date and Time:</label>
                <input type="datetime-local" id="one_time_date" name="one_time_date" required>
            </div>

            <div class="form-group">
                <label for="schedule_type">Frequency:</label>
                <select id="schedule_type" name="schedule_type">
                    <option value="once">Once</option>
                    <option value="monthly">Monthly</option>
                </select>
            </div>

            <div class="form-group">
                <label for="day_of_month">Day of Month (1-28)</label>
                <input type="number" id="day_of_month" name="day_of_month"  min="1" max="28" required>
            </div>

            <button type="submit" class="btn">Schedule Transfer</button>
            <button type="reset" class="btn btn-secondary">Clear</button>
        </form>

        <h3 style="margin-top: 40px; color: #34495e;">Scheduled Transfers</h3>
        <table class="data-table">
            <thead>
            <tr>
                <th>Ref ID</th>
                <th>To Account</th>
                <th>Amount</th>
                <th>Scheduled For</th>
                <th>Frequency</th>
                <th>Status</th>

            </tr>
            </thead>
            <tbody>

            <%
                List<Scheduler> schedulers = (List<Scheduler>) request.getAttribute("scheduler");

                if (schedulers != null) {
                    for (lk.example.app.core.model.Scheduler scheduler : schedulers) {
            %>
            <tr>
                <td><%= scheduler.getId() %></td>
                <td><%= scheduler.getToAccount() %></td>
                <td>LKR <%= String.format("%,.2f", scheduler.getAmount()) %></td>
                <td><%= scheduler.getOneTimeExecutionDate() %></td>

                <td>
                    <span class="<%= scheduler.isAcceptableTime()  ? "status-monthly" : "status-once" %>">
                        <%= scheduler.isAcceptableTime() ? "Monthly" : "Once" %>
                    </span>
                </td>

                <td>
                    <span class="<%= scheduler.isActive() ? "status-active" : "status-inactive" %>">
                        <%= scheduler.isActive() ? "ACTIVE" : "INACTIVE" %>
                    </span>
                </td>



            </tr>
            <%
                    }
                }
            %>


            </tbody>
        </table>
    </div>

    <div id="invoiceView" class="feature-section">
        <h2>Invoices & Transfer History</h2>
        <form style="display: flex; gap: 15px; margin-bottom: 20px; align-items: flex-end;">
            <div class="form-group" style="margin-bottom: 0; flex-grow: 1;">
                <label for="invoiceDateFrom">From Date:</label>
                <input type="date" id="invoiceDateFrom">
            </div>
            <div class="form-group" style="margin-bottom: 0; flex-grow: 1;">
                <label for="invoiceDateTo">To Date:</label>
                <input type="date" id="invoiceDateTo">
            </div>
            <button type="submit" class="btn" style="padding: 10px 20px;">Filter</button>
        </form>

        <table class="data-table">
            <thead>
            <tr>
                <th>Transaction ID</th>
                <th>Date</th>
                <th>From Account</th>
                <th>To Account</th>
                <th>Amount</th>
                <th>Status</th>
                <th>Invoice</th>
            </tr>
            </thead>
            <tbody>
            <tr>
                <td>TRX-0001</td>
                <td>2025-07-15</td>
                <td>1234567890</td>
                <td>9876543210</td>
                <td>LKR 10,000.00</td>
                <td><span class="status-completed">Completed</span></td>
                <td class="invoice-actions">
                    <button type="button" class="btn btn-secondary">View Invoice</button>
                    <button type="button" class="btn btn-secondary">Download PDF</button>
                </td>
            </tr>
            <tr>
                <td>TRX-0002</td>
                <td>2025-07-14</td>
                <td>0987654321</td>
                <td>1122334455</td>
                <td>LKR 2,500.00</td>
                <td><span class="status-failed">Failed</span></td>
                <td class="invoice-actions">
                    <button type="button" class="btn btn-secondary" disabled>View Invoice</button>
                    <button type="button" class="btn btn-secondary" disabled>Download PDF</button>
                </td>
            </tr>
            <tr>
                <td>TRX-0003</td>
                <td>2025-07-13</td>
                <td>1234567890</td>
                <td>0001112223</td>
                <td>LKR 50,000.00</td>
                <td><span class="status-completed">Completed</span></td>
                <td class="invoice-actions">
                    <button type="button" class="btn btn-secondary">View Invoice</button>
                    <button type="button" class="btn btn-secondary">Download PDF</button>
                </td>
            </tr>
            </tbody>
        </table>
    </div>


</div>

<script>
    document.addEventListener('DOMContentLoaded', function() {
        const navLinks = document.querySelectorAll('.nav-menu a');
        const featureSections = document.querySelectorAll('.feature-section');


        function showFeature(featureId) {
            featureSections.forEach(section => {
                section.classList.remove('active');
            });
            document.getElementById(featureId).classList.add('active');

            navLinks.forEach(link => {
                link.classList.remove('active');
            });
            document.querySelector(`.nav-menu a[data-feature="${featureId}"]`).classList.add('active');
        }


        navLinks.forEach(link => {
            link.addEventListener('click', function(event) {
                event.preventDefault();
                const featureId = this.dataset.feature;
                showFeature(featureId);
            });
        });

    });



</script>
</body>
</html>