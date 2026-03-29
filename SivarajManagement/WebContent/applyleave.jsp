	<!DOCTYPE html>
<html>
<head>
<title>Apply Leave</title>

<style>

body{
    margin:0;
    font-family:'Segoe UI',sans-serif;
    background:linear-gradient(135deg,#667eea,#764ba2);
    height:100vh;
    display:flex;
    align-items:center;
    justify-content:center;
}

/* CARD */
.leave-card{
    width:420px;
    background:#ffffff;
    padding:25px;
    border-radius:15px;
    box-shadow:0 12px 30px rgba(0,0,0,0.25);
}

.leave-card h2{
    text-align:center;
    margin-bottom:20px;
    color:#4a148c;
    font-size:22px;
}

/* 🔥 INNER FORM ALIGNMENT */
.form-group{
    width:85%;
    margin:0 auto;
}

/* LABEL */
label{
    font-weight:600;
    color:#333;
    margin-bottom:5px;
    display:block;
    font-size:14px;
}

/* INPUT DESIGN */
input,select,textarea{
    width:100%;
    padding:9px 11px;
    margin-bottom:14px;
    border-radius:7px;
    border:1px solid #ccc;
    font-size:14px;
}

input:focus,select:focus,textarea:focus{
    border-color:#764ba2;
    outline:none;
    box-shadow:0 0 5px rgba(118,75,162,0.4);
}

textarea{
    resize:none;
    height:70px;
}

/* DATE ROW */
.date-row{
    display:flex;
    gap:10px;
}

/* BUTTON */
button{
    width:100%;
    padding:11px;
    background:linear-gradient(135deg,#667eea,#764ba2);
    border:none;
    border-radius:8px;
    font-size:15px;
    color:#fff;
    font-weight:bold;
    cursor:pointer;
    transition:0.2s;
}

button:hover{
    transform:translateY(-2px);
    box-shadow:0 6px 15px rgba(118,75,162,0.5);
}

</style>
</head>

<body>

<div class="leave-card">

<h2>Apply Leave</h2>

<form action="ApplyLeaveServlet" method="post">

<div class="form-group">

<label>Employee Name</label>
<input type="text" name="employeeName" placeholder="Your name" required>

<label>Leave Type</label>
<select name="leaveType" required>
<option value="">Select Leave Type</option>
<option>Casual Leave</option>
<option>Sick Leave</option>
<option>Paid Leave</option>
<option>Unpaid Leave</option>
</select>

<div class="date-row">
<div>
<label>From Date</label>
<input type="date" name="fromDate" required>
</div>

<div>
<label>To Date</label>
<input type="date" name="toDate" required>
</div>
</div>

<label>Reason</label>
<textarea name="reason" placeholder="Explain your reason" required></textarea>

<button type="submit">Submit Leave Request</button>

</div>

</form>

</div>

</body>
</html>