<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Login</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: Arial, sans-serif;
}

body {
    height: 100vh;
    background: linear-gradient(135deg, #667eea, #764ba2);
    display: flex;
    justify-content: center;
    align-items: center;
}

.login-box {
    background: #fff;
    width: 330px;
    padding: 30px;
    border-radius: 8px;
    box-shadow: 0 10px 25px rgba(0,0,0,0.25);
}

.login-box h2 {
    text-align: center;
    margin-bottom: 25px;
    color: #333;
}

.input-group {
    position: relative;
    margin-bottom: 20px;
}

.input-group input,
.input-group select {
    width: 100%;
    padding: 10px;
    border: 1px solid #ccc;
    border-radius: 4px;
    outline: none;
    font-size: 14px;
}

.input-group label {
    position: absolute;
    top: -8px;
    left: 10px;
    font-size: 11px;
    background: #fff;
    padding: 0 5px;
    color: #667eea;
}

button {
    width: 100%;
    padding: 10px;
    border: none;
    background: #667eea;
    color: #fff;
    font-size: 15px;
    border-radius: 4px;
    cursor: pointer;
}

button:hover {
    background: #5a67d8;
}
</style>

</head>
<body>

<form class="login-box" action="LoginServlet" method="post">
    <h2>Login</h2>

    <div class="input-group">
        <label>Username</label>
        <input type="text" name="username" required>
    </div>

    <div class="input-group">
        <label>Password</label>
        <input type="password" name="password" required>
    </div>

    <div class="input-group">
        <label>Role</label>
        <select name="role" required>
            <option value="">-- Select Role --</option>
            <option value="admin">Admin</option>
            <option value="employee">employee</option>
        </select>
    </div>

    <button type="submit">Login</button>
</form>

</body>
</html>
