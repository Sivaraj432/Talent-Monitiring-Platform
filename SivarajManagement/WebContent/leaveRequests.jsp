<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
<title>Leave Requests</title>

<style>

body{
    margin:0;
    font-family:Segoe UI;
    background:#f4f6f9;
    padding:40px;
}

h2{
    text-align:center;
    color:#2c3e50;
}

table{
    width:90%;
    margin:auto;
    border-collapse:collapse;
    background:white;
    box-shadow:0 5px 15px rgba(0,0,0,0.15);
}

th{
    background:#34495e;
    color:white;
    padding:12px;
}

td{
    padding:10px;
    text-align:center;
    border-bottom:1px solid #ddd;
}

tr:hover{
    background:#f2f2f2;
}

/* BUTTONS */
.btn{
    padding:6px 12px;
    border:none;
    border-radius:5px;
    color:white;
    cursor:pointer;
    font-weight:bold;
}

.approve{
    background:#27ae60;
}

.reject{
    background:#e74c3c;
}

</style>
</head>

<body>

<h2>Employee Leave Requests</h2>

<table>
<tr>
<th>ID</th>
<th>Name</th>
<th>Type</th>
<th>From</th>
<th>To</th>
<th>Reason</th>
<th>Status</th>
<th>Action</th>
</tr>

<%
Class.forName("com.mysql.jdbc.Driver");

Connection con = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/employee_db","root","root");

Statement st = con.createStatement();
ResultSet rs = st.executeQuery("SELECT * FROM leave_requests");

while(rs.next()){
%>

<tr>
<td><%=rs.getInt("id")%></td>
<td><%=rs.getString("employee_name")%></td>
<td><%=rs.getString("leave_type")%></td>
<td><%=rs.getDate("from_date")%></td>
<td><%=rs.getDate("to_date")%></td>
<td><%=rs.getString("reason")%></td>
<td><b><%=rs.getString("status")%></b></td>

<td>

<form action="LeaveActionServlet" method="post" style="display:inline;">
<input type="hidden" name="leaveId" value="<%=rs.getInt("id")%>">
<input type="hidden" name="action" value="Approved">
<button class="btn approve">Approve</button>
</form>

<form action="LeaveActionServlet" method="post" style="display:inline;">
<input type="hidden" name="leaveId" value="<%=rs.getInt("id")%>">
<input type="hidden" name="action" value="Rejected">
<button class="btn reject">Reject</button>
</form>

</td>
</tr>

<%
}
con.close();
%>

</table>

</body>
</html>