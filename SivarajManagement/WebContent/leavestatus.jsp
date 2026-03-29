<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
<title>Leave Report</title>

<style>

body{
    font-family:Arial;
    background:#f4f6f8;
    padding:30px;
}

h2{
    text-align:center;
    margin-bottom:25px;
}

.container{
    display:flex;
    flex-wrap:wrap;
    justify-content:center;
    gap:20px;
}

.card{
    width:320px;
    background:white;
    padding:18px;
    border-radius:8px;
    box-shadow:0 4px 12px rgba(0,0,0,0.15);
}

.label{
    font-weight:bold;
    color:#333;
}

.card p{
    margin:8px 0;
}

/* status colors */
.pending{
    color:orange;
    font-weight:bold;
}

.approved{
    color:green;
    font-weight:bold;
}

.rejected{
    color:red;
    font-weight:bold;
}

</style>
</head>

<body>

<h2>Employee Leave Report</h2>

<div class="container">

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
String statusClass = "pending";

if(status != null){
    if(status.equalsIgnoreCase("Approved"))
        statusClass="approved";
    else if(status.equalsIgnoreCase("Rejected"))
        statusClass="rejected";
}
%>

<div class="card">

<p><span class="label">Employee:</span>
<%= rs.getString("employee_name") %></p>

<p><span class="label">Leave Type:</span>
<%= rs.getString("leave_type") %></p>

<p><span class="label">From:</span>
<%= rs.getDate("from_date") %></p>

<p><span class="label">To:</span>
<%= rs.getDate("to_date") %></p>

<p><span class="label">Reason:</span>
<%= rs.getString("reason") %></p>

<p>
<span class="label">Status:</span>
<span class="<%=statusClass%>">
<%= status %>
</span>
</p>

</div>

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

</div>

</body>
</html>