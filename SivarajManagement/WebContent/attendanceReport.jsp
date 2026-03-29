<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
<title>Attendance Report</title>

<style>
body{
    font-family:Arial;
    background:#f4f6f8;
    padding:20px;
}

table{
    width:80%;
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
</style>
</head>

<body>

<h2 align="center">Attendance Report</h2>

<table>
<tr>
<th>ID</th>
<th>Employee Name</th>
<th>Date</th>
<th>Status</th>
</tr>

<%
Connection con = null;
PreparedStatement ps = null;
ResultSet rs = null;

try{

Class.forName("com.mysql.jdbc.Driver");

con = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/employee_db",
"root","root");

String sql = "SELECT * FROM attendance ORDER BY attendance_date DESC";

ps = con.prepareStatement(sql);
rs = ps.executeQuery();

while(rs.next()){
%>

<tr>
<td><%=rs.getInt("id")%></td>
<td><%=rs.getString("employee_name")%></td>
<td><%=rs.getDate("attendance_date")%></td>
<td><%=rs.getString("status")%></td>
</tr>

<%
}

}catch(Exception e){
out.println("Error : "+e.getMessage());
}finally{
if(rs!=null) rs.close();
if(ps!=null) ps.close();
if(con!=null) con.close();
}
%>

</table>

</body>
</html>