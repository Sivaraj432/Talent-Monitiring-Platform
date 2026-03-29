<!DOCTYPE html>
<html>
<head>
<title>Generate Payslip</title>

<style>
body{
    font-family: Arial, sans-serif;
    background:#f4f6f8;
    margin:0;
    padding:20px;
    display:flex;
    justify-content:center;
}

.container{
    width:320px;
    background:#fff;
    padding:10px 12px;
    border-radius:6px;
    box-shadow:0 0 6px rgba(0,0,0,0.1);
}

h2{
    text-align:center;
    font-size:18px;
    margin:0 0 8px 0;
}

/* 🔥 compact rows */
.form-row{
    margin-bottom:6px;
}

label{
    font-size:12px;
    font-weight:600;
}

input{
    width:100%;
    padding:5px;
    font-size:12px;
    border:1px solid #ccc;
    border-radius:3px;
    margin-top:2px;
}

button{
    width:100%;
    padding:6px;
    margin-top:8px;
    font-size:13px;
    background:#2c7be5;
    color:white;
    border:none;
    border-radius:4px;
    cursor:pointer;
}

button:hover{
    background:#1a68d1;
}
</style>
</head>

<body>

<div class="container">
<h2>Generate Payslip</h2>

<form action="GeneratePayslipServlet" method="post">

<div class="form-row">
<label>Employee Name</label>
<input type="text" name="empName" required>
</div>

<div class="form-row">
<label>Department</label>
<input type="text" name="department" required>
</div>

<div class="form-row">
<label>Month</label>
<input type="text" name="month" required>
</div>

<div class="form-row">
<label>Basic Salary</label>
<input type="number" name="basicSalary" required>
</div>

<div class="form-row">
<label>HRA</label>
<input type="number" name="hra" required>
</div>

<div class="form-row">
<label>Allowance</label>
<input type="number" name="allowance" required>
</div>

<div class="form-row">
<label>Deductions</label>
<input type="number" name="deduction" required>
</div>

<button type="submit">Generate Payslip</button>

</form>
</div>

</body>
</html>