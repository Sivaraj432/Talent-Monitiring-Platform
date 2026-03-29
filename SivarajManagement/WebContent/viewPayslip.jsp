<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
<title>View Payslip</title>

<style>
body{
    font-family: Arial;
    background:#f4f6f8;
    padding:20px;
}

table{
    width:90%;
    margin:auto;
    border-collapse:collapse;
    background:white;
}

th,td{
    border:1px solid #ccc;
    padding:10px;
    text-align:center;
}

th{
    background:#2c7be5;
    color:white;
}

h2{
    text-align:center;
}
</style>
</head>

<body>

<h2>Employee Payslip Details</h2>

<table>
<tr>
<th>ID</th>
<th>Employee Name</th>
<th>Department</th>
<th>Month</th>
<th>Basic Salary</th>
<th>HRA</th>
<th>Allowance</th>
<th>Deduction</th>
</tr>

<%
Connection con=null;
PreparedStatement ps=null;
ResultSet rs=null;

try{

    Class.forName("com.mysql.jdbc.Driver");

    con = DriverManager.getConnection(
    "jdbc:mysql://localhost:3306/employee_db",
    "root","root");

    String sql="SELECT * FROM payslip";
    ps=con.prepareStatement(sql);

    rs=ps.executeQuery();

    while(rs.next()){
%>

<tr>
<td><%=rs.getInt("id")%></td>
<td><%=rs.getString("emp_name")%></td>
<td><%=rs.getString("department")%></td>
<td><%=rs.getString("month")%></td>
<td><%=rs.getDouble("basic_salary")%></td>
<td><%=rs.getDouble("hra")%></td>
<td><%=rs.getDouble("allowance")%></td>
<td><%=rs.getDouble("deduction")%></td>
</tr>

<%
    }

}catch(Exception e){
    out.println("Error : "+e.getMessage());
}
%>

</table>

</body>
</html>