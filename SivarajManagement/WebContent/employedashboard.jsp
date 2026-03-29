<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>


<!DOCTYPE html>
<html>
<head>
    <title>Employee Dashboard</title>

    <style>
        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background-color: #f4f6f9;
        }

        .header {
            background-color: #2c3e50;
            color: white;
            padding: 15px 30px;
            font-size: 22px;
            font-weight: bold;
        }

        .container {
            display: flex;
        }

        .sidebar {
            width: 260px;
            background-color: #34495e;
            min-height: 100vh;
            padding-top: 20px;
        }

        .sidebar h3 {
            color: #ecf0f1;
            text-align: center;
            margin-bottom: 20px;
        }

        .sidebar a {
            display: block;
            padding: 12px 20px;
            color: #ecf0f1;
            text-decoration: none;
            font-size: 15px;
            border-left: 4px solid transparent;
        }

        .sidebar a:hover {
            background-color: #2c3e50;
            border-left: 4px solid #1abc9c;
        }

        .content {
            flex: 1;
            padding: 30px;
        }

        .card {
            background-color: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        }

        .card h2 {
            margin-top: 0;
            color: #2c3e50;
        }

        .card p {
            color: #555;
        }
    </style>
</head>

<body>

<div class="header">
    Employee Dashboard
</div>

<div class="container">

    <!-- Sidebar -->
    <div class="sidebar">
        <h3>Employee Menu</h3>

        <a href="Attendance.jsp">Attendance</a>
        <a href="applyleave.jsp">Apply Leave</a>
        <a href="leavestatus.jsp">Leave Status</a>
        <a href="payslip.jsp">Payslip</a>

        <a href="logout.jsp" style="color:#e74c3c;">Logout</a>
    </div>

    <!-- Main Content -->
    <div class="content">
        <div class="card">
            <h2>Welcome Employee</h2>
            <p>
                Use the menu on the left to mark attendance, apply leave,
                view leave status, download payslips, and manage your profile.
            </p>
        </div>
    </div>

</div>

</body>
</html>
