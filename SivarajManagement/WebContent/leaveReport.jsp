<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
<title>Leave Report</title>

<style>
body{
    font-family:Arial;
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

.status-pending{ color:orange; font-weight:bold; }
.status-approved{ color:green; font-weight:bold; }
.status-rejected{ color:red; font-weight:bold; }

h2{
    text-align:center;
}
</style>
</head>

<body>

<h2>Employee Leave Report</h2>

<table>

<tr>
<th>ID</th>
<th>Employee Name</th>
<th>Leave Type</th>
<th>From</th>
<th>To</th>
<th>Reason</th>
<th>Status</th>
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

String sql="SELECT * FROM leave_requests ORDER BY from_date DESC";

ps=con.prepareStatement(sql);
rs=ps.executeQuery();

while(rs.next()){
String status = rs.getString("status");
%>

<tr>
<td><%=rs.getInt("id")%></td>
<td><%=rs.getString("employee_name")%></td>
<td><%=rs.getString("leave_type")%></td>
<td><%=rs.getDate("from_date")%></td>
<td><%=rs.getDate("to_date")%></td>
<td><%=rs.getString("reason")%></td>

<td class="
<%= status.equalsIgnoreCase("Approved") ? "status-approved" :
    status.equalsIgnoreCase("Rejected") ? "status-rejected" :
    "status-pending" %>">

<%=status%>

</td>

</tr>

<%
}

}catch(Exception e){
out.println("Error : "+e.getMessage());
}
finally{
if(rs!=null) rs.close();
if(ps!=null) ps.close();
if(con!=null) con.close();
}
%>

</table>

</body>
</html>