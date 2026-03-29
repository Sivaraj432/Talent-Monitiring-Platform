<%@ page language="java" %>
<%
if(session==null || session.getAttribute("adminId")==null){
    response.sendRedirect("../login.jsp"); return;
}
%>
<html>
<head><title>View Attendance</title></head>
<body>

<h2>Attendance Records</h2>

<p>Attendance list will be shown here</p>

</body>
</html>
