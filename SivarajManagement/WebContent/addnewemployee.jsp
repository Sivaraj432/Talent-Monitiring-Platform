<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<title>Add Employee</title>

<style>
body{
    margin:0;
    font-family:Arial,sans-serif;
    background:#eef2f7;
}
.container{
    width:420px;
    margin:100px auto;
    background:#fff;
    padding:30px;
    border-radius:12px;
    box-shadow:0 6px 15px rgba(0,0,0,0.15);
}
h2{
    text-align:center;
    margin-bottom:25px;
}
input{
    width:100%;
    padding:10px;
    margin-bottom:18px;
}
button{
    width:100%;
    padding:12px;
    background:#3498db;
    color:white;
    border:none;
}
</style>
</head>

<body>
<div class="container">

<h2>Add Employee</h2>

<form action="AddEmployeeServlet" method="post">

<label>Employee Name</label>
<input type="text" name="employeeName" required>

<label>Email</label>
<input type="email" name="email" required>

<label>Phone</label>
<input type="text" name="phone" required>

<label>Department</label>
<input type="text" name="department" required>

<button type="submit">Add Employee</button>

</form>
</div>
</body>
</html>