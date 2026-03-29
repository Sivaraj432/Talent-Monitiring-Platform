<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard</title>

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

        .sidebar h2 {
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

        .logout {
            color: #e74c3c !important;
            font-weight: bold;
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
    </style>
</head>

<body>

<div class="header">
    Admin Dashboard
</div>

<div class="container">

    <div class="sidebar">
        <h2>Admin Menu</h2>

        <a href="addnewemployee.jsp">Add Employee</a>
        <a href="UpdateEmployee.jsp">View Employee</a>
        <a href="deleteEmployee.jsp">Delete Employee</a>
        <a href="leaveRequests.jsp">Leave Requests</a>
        <a href="generatePayslip.jsp">Generate Payslip</a>
        <a href="viewPayslip.jsp">View Payslips</a>
        <a href="attendanceReport.jsp">Attendance Report</a>
        <a href="leaveReport.jsp">Leave Report</a>
        <a href="logout.jsp" class="logout">Logout</a>
    </div>

    <div class="content">
        <div class="card">
            <h2>Welcome Admin</h2>
            <p>
                Use the menu on the left to manage employees, attendance,
                leave requests, payroll, and reports.
            </p>
        </div>
    </div>

</div>

</body>
</html>
