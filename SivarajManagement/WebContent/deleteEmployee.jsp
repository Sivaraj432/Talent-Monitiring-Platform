<%@ page language="java" %>

<!DOCTYPE html>
<html>
<head>
<title>Delete Employee</title>

<style>

body{
    margin:0;
    font-family:Arial, sans-serif;
    background:#f4f6f9;   /* ✅ pink remove */
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
}

/* CARD */
.container{
    width:380px;
    background:#ffffff;
    padding:30px;
    border-radius:12px;
    box-shadow:0 8px 20px rgba(0,0,0,0.15);
    text-align:center;
}

h2{
    margin-bottom:25px;
    color:#2c3e50;
}

/* INPUT */
input{
    width:90%;
    padding:11px;
    border-radius:6px;
    border:1px solid #ccc;
    margin-bottom:20px;
    font-size:14px;
}

input:focus{
    outline:none;
    border-color:#3498db;
    box-shadow:0 0 5px rgba(52,152,219,0.4);
}

/* BUTTON */
button{
    width:95%;
    padding:12px;
    background:#3498db;
    color:white;
    border:none;
    border-radius:7px;
    font-size:15px;
    font-weight:bold;
    cursor:pointer;
    transition:0.2s;
}

button:hover{
    background:#2980b9;
    transform:translateY(-2px);
}

</style>
</head>

<body>

<div class="container">

<h2>Delete Employee</h2>

<form action="DeleteEmployeeServlet" method="post">
    <input type="text" name="empId" placeholder="Enter Employee ID" required>
    <button type="submit">Delete Employee</button>
</form>

</div>

</body>
</html>