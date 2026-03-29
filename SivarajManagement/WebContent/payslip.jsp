<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Payslip</title>

<style>

body{
    margin:0;
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background:#f4f6f8;   /* light grey clean background */
    font-family:Arial, sans-serif;
}

/* main card */
.payslip{
    width:420px;
    background:#fff;
    padding:30px;
    border-radius:10px;
    box-shadow:0 15px 35px rgba(0,0,0,0.25);
}

h2{
    text-align:center;
    margin-bottom:25px;
    color:#333;
    border-bottom:2px solid #667eea;
    padding-bottom:10px;
}

.row{
    display:flex;
    justify-content:space-between;
    margin:12px 0;
    font-size:15px;
}

.label{
    font-weight:bold;
    color:#555;
}

.value{
    font-weight:600;
    color:#111;
}

.salary-section{
    margin-top:20px;
    padding-top:15px;
    border-top:1px solid #ddd;
}

.amount{
    color:#2c7be5;
    font-weight:bold;
}

</style>
</head>

<body>

<%
Connection con=null;
PreparedStatement ps=null;
ResultSet rs=null;

try{

Class.forName("com.mysql.jdbc.Driver");

con = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/employee_db?useUnicode=true&characterEncoding=UTF-8",
"root","root");

String sql="SELECT * FROM payslip ORDER BY id DESC LIMIT 1";
ps=con.prepareStatement(sql);
rs=ps.executeQuery();

if(rs.next()){
%>

<div class="payslip">

<h2>Payslip</h2>

<div class="row">
<span class="label">Employee Name</span>
<span class="value"><%=rs.getString("emp_name")%></span>
</div>

<div class="row">
<span class="label">Department</span>
<span class="value"><%=rs.getString("department")%></span>
</div>

<div class="row">
<span class="label">Month</span>
<span class="value"><%=rs.getString("month")%></span>
</div>

<div class="salary-section">

<div class="row">
<span class="label">Basic Salary</span>
<span class="amount">₹ <%=rs.getDouble("basic_salary")%></span>
</div>

<div class="row">
<span class="label">HRA</span>
<span class="amount">₹ <%=rs.getDouble("hra")%></span>
</div>

<div class="row">
<span class="label">Allowance</span>
<span class="amount">₹ <%=rs.getDouble("allowance")%></span>
</div>

<div class="row">
<span class="label">Deductions</span>
<span class="amount">₹ <%=rs.getDouble("deduction")%></span>
</div>

</div>

</div>

<%
}else{
out.println("<h3>No Payslip Found</h3>");
}

}catch(Exception e){
out.println("Error : "+e.getMessage());
}
%>

</body>
</html>