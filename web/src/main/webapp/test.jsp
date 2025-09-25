<%--<%@ page import="lk.jiat.assignment.entities.User" %>--%>
<%--<%@ page import="lk.jiat.assignment.entities.Account" %>--%>
<%--<%@ page contentType="text/html;charset=UTF-8" language="java" %>--%>
<%--<%--%>
<%--    User user = (User) session.getAttribute("user");--%>
<%--    Account account = (Account) session.getAttribute("account");--%>
<%--    if (user == null || account == null) {--%>
<%--        response.sendRedirect("login.jsp");--%>
<%--        return;--%>
<%--    }--%>
<%--%>--%>
<html>
<head>
    <title>FlexiBank Portal</title>
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap');

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Poppins', sans-serif;
            background-color: #f8f9fa;
            color: #333;
            line-height: 1.6;
        }

        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 20px;
        }

        .header {
            background: white;
            padding: 20px 30px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
            margin-bottom: 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .logo {
            font-size: 2rem;
            font-weight: 700;
            color: #2c3e50;
        }

        .user-info {
            display: flex;
            align-items: center;
            gap: 20px;
        }

        .user-profile {
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .avatar {
            width: 50px;
            height: 50px;
            background: #3498db;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-weight: 600;
            font-size: 1.2rem;
        }

        .user-details h3 {
            margin: 0;
            color: #2c3e50;
            font-size: 1.1rem;
        }

        .user-details p {
            margin: 0;
            color: #666;
            font-size: 0.9rem;
        }

        .logout-btn {
            background: #e74c3c;
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 5px;
            cursor: pointer;
            text-decoration: none;
            font-weight: 500;
            transition: background 0.3s;
        }

        .logout-btn:hover {
            background: #c0392b;
        }

        .dashboard-row {
            display: grid;
            grid-template-columns: 1fr 2fr;
            gap: 30px;
            margin-bottom: 30px;
        }

        .balance-card {
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
            text-align: center;
            border-left: 4px solid #3498db;
        }

        .balance-title {
            color: #666;
            font-size: 1rem;
            margin-bottom: 15px;
        }

        .balance-amount {
            font-size: 2.5rem;
            font-weight: 700;
            color: #2c3e50;
            margin-bottom: 10px;
        }

        .account-number {
            color: #999;
            font-size: 0.9rem;
        }

        .stats-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 20px;
        }

        .stat-card {
            background: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
            text-align: center;
        }

        .stat-number {
            font-size: 1.8rem;
            font-weight: 600;
            color: #3498db;
            margin-bottom: 8px;
        }

        .stat-label {
            color: #666;
            font-size: 0.9rem;
        }

        .actions-section {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(400px, 1fr));
            gap: 30px;
        }

        .action-card {
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
        }

        .card-header {
            display: flex;
            align-items: center;
            gap: 15px;
            margin-bottom: 25px;
            padding-bottom: 15px;
            border-bottom: 2px solid #ecf0f1;
        }

        .card-icon {
            width: 40px;
            height: 40px;
            background: #3498db;
            border-radius: 8px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.2rem;
            color: white;
        }

        .card-title {
            color: #2c3e50;
            font-size: 1.3rem;
            font-weight: 600;
            margin: 0;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-label {
            display: block;
            margin-bottom: 8px;
            color: #2c3e50;
            font-weight: 500;
        }

        .form-input {
            width: 100%;
            padding: 12px;
            border: 2px solid #e0e0e0;
            border-radius: 5px;
            font-size: 1rem;
            transition: border-color 0.3s;
        }

        .form-input:focus {
            outline: none;
            border-color: #3498db;
        }

        .form-select {
            width: 100%;
            padding: 12px;
            border: 2px solid #e0e0e0;
            border-radius: 5px;
            font-size: 1rem;
            background: white;
            cursor: pointer;
        }

        .form-select:focus {
            outline: none;
            border-color: #3498db;
        }

        .submit-btn {
            width: 100%;
            padding: 15px;
            background: #3498db;
            color: white;
            border: none;
            border-radius: 5px;
            font-size: 1.1rem;
            font-weight: 600;
            cursor: pointer;
            transition: background 0.3s;
            margin-top: 10px;
        }

        .submit-btn:hover {
            background: #2980b9;
        }

        .schedule-options {
            margin-top: 15px;
            padding: 20px;
            background: #f8f9fa;
            border-radius: 5px;
            border: 1px solid #e0e0e0;
        }

        .history-section {
            text-align: center;
            margin-top: 25px;
        }

        .history-link {
            color: #3498db;
            text-decoration: none;
            font-weight: 500;
            padding: 10px 20px;
            border: 2px solid #3498db;
            border-radius: 5px;
            transition: all 0.3s;
        }

        .history-link:hover {
            background: #3498db;
            color: white;
        }

        @media (max-width: 768px) {
            .dashboard-row {
                grid-template-columns: 1fr;
            }

            .stats-grid {
                grid-template-columns: 1fr;
            }

            .actions-section {
                grid-template-columns: 1fr;
            }

            .header {
                flex-direction: column;
                gap: 20px;
            }
        }
    </style>
</head>
<body>

<div class="container">
    <div class="header">
        <div class="logo">FlexiBank</div>
        <div class="user-info">
            <div class="user-profile">
                <div class="avatar">H</div>
                <div class="user-details">
                    <h3>Hasitha</h3>
                    <p>hnipun@gmail.com</p>
                </div>
            </div>
            <a href="logout" class="logout-btn">Logout</a>
        </div>
    </div>

    <div class="dashboard-row">
        <div class="balance-card">
            <div class="balance-title">Current Balance</div>
            <div class="balance-amount">LKR 10</div>
            <div class="account-number">Account #100</div>
        </div>

        <div class="stats-grid">
            <div class="stat-card">
                <div class="stat-number">0</div>
                <div class="stat-label">Pending Transfers</div>
            </div>
            <div class="stat-card">
                <div class="stat-number">0</div>
                <div class="stat-label">This Month</div>
            </div>
            <div class="stat-card">
                <div class="stat-number">1</div>
                <div class="stat-label">Active Account</div>
            </div>
            <div class="stat-card">
                <div class="stat-number">24/7</div>
                <div class="stat-label">Service</div>
            </div>
        </div>
    </div>

    <div class="actions-section">
        <div class="action-card">
            <div class="card-header">
                <div class="card-icon">💸</div>
                <h3 class="card-title">Quick Transfer</h3>
            </div>
            <form action="customer-actions" method="post">
                <input type="hidden" name="action" value="transfer">
                <div class="form-group">
                    <label class="form-label">Destination Account</label>
                    <input type="text" name="to_account" class="form-input" placeholder="Enter recipient account number" required>
                </div>
                <div class="form-group">
                    <label class="form-label">Amount (LKR)</label>
                    <input type="number" name="amount" step="0.01" class="form-input" placeholder="0.00" required>
                </div>
                <button type="submit" class="submit-btn">Transfer Funds</button>
            </form>
        </div>

        <div class="action-card">
            <div class="card-header">
                <div class="card-icon">⏰</div>
                <h3 class="card-title">Schedule Payment</h3>
            </div>
            <form action="customer-actions" method="post">
                <input type="hidden" name="action" value="schedule">
                <div class="form-group">
                    <label class="form-label">Payee Account</label>
                    <input type="text" name="to_account_schedule" class="form-input" placeholder="Enter account number" required>
                </div>
                <div class="form-group">
                    <label class="form-label">Payment Amount</label>
                    <input type="number" name="amount_schedule" step="0.01" class="form-input" placeholder="0.00" required>
                </div>
                <div class="form-group">
                    <label class="form-label">Payment Schedule</label>
                    <select name="schedule_type" class="form-select" onchange="toggleScheduleOptions(this.value)">
                        <option value="one-time">One-time Payment</option>
                        <option value="recurring">Recurring Payment</option>
                    </select>
                </div>

                <div id="one-time-options" class="schedule-options">
                    <div class="form-group">
                        <label class="form-label">Payment Date & Time</label>
                        <input type="datetime-local" name="one_time_date" class="form-input">
                    </div>
                </div>

                <div id="recurring-options" class="schedule-options" style="display:none;">
                    <div class="form-group">
                        <label class="form-label">Day of Month (1-28)</label>
                        <input type="number" name="day_of_month" min="1" max="28" class="form-input" placeholder="15">
                    </div>
                </div>

                <button type="submit" class="submit-btn">Schedule Payment</button>
            </form>

            <div class="history-section">
                <a href="customer-actions?action=view_history" class="history-link">View Transaction History</a>
            </div>
        </div>
    </div>
</div>

<script>
    function toggleScheduleOptions(type) {
        const oneTimeOptions = document.getElementById('one-time-options');
        const recurringOptions = document.getElementById('recurring-options');

        if (type === 'one-time') {
            oneTimeOptions.style.display = 'block';
            oneTimeOptions.querySelector('input').required = true;
            recurringOptions.style.display = 'none';
            recurringOptions.querySelector('input').required = false;
        } else {
            oneTimeOptions.style.display = 'none';
            oneTimeOptions.querySelector('input').required = false;
            recurringOptions.style.display = 'block';
            recurringOptions.querySelector('input').required = true;
        }
    }

    document.addEventListener('DOMContentLoaded', function() {
        const scheduleSelect = document.querySelector('select[name="schedule_type"]');
        if (scheduleSelect) {
            toggleScheduleOptions(scheduleSelect.value);
        }
    });
</script>

</body>
</html>