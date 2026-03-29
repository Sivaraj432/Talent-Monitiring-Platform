<%@ page import="java.sql.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Employees</title>
<style>
body {
    font-family: "Poppins", sans-serif;
    background: linear-gradient(135deg,#00bfa5,#80deea);
    padding: 30px;
}
h2 {
    text-align: center;
    color: #00796b;
    margin-bottom: 20px;
}
table {
    width: 100%;
    max-width: 900px;
    margin: auto;
    border-collapse: collapse;
    background: #fff;
    border-radius: 10px;
    overflow: hidden;
    box-shadow: 0 4px 15px rgba(0,0,0,0.15);
}
th, td {
    padding: 10px;
    text-align: left;
    border-bottom: 1px solid #ddd;
    font-size: 14px;
    color: #333;
}
th {
    background: #009688;
    color: #fff;
}
tr:nth-child(even) {
    background: #f9f9f9;
}
tr:hover {
    background: #e0f2f1;
}
</style>
</head>
<body>

<h2>All Employees</h2>

<table>
<tr>
    <th>Name</th>
    <th>Email</th>
    <th>Phone</th>
    <th>Department</th>
</tr>

<%
    String url = "jdbc:mysql://localhost:3306/employee_db";
    String user = "root";
    String pwd = "root";

    try {
        Class.forName("com.mysql.jdbc.Driver");
        Connection con = DriverManager.getConnection(url, user, pwd);

        String sql = "SELECT employee_name, email, phone, department FROM employees";
        PreparedStatement ps = con.prepareStatement(sql);
        ResultSet rs = ps.executeQuery();

        while(rs.next()) {
            String name = rs.getString("employee_name");
            String email = rs.getString("email");
            String phone = rs.getString("phone");
            String department = rs.getString("department");
%>
<tr>
    <td><%= (name != null ? name : "") %></td>
    <td><%= (email != null ? email : "") %></td>
    <td><%= (phone != null ? phone : "") %></td>
    <td><%= (department != null ? department : "") %></td>
</tr>
<%
        }
        con.close();
    } catch(Exception e) {
        e.printStackTrace();
    }
%>

</table>
</body>
</html>