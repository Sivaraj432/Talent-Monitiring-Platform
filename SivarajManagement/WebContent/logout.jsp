<!DOCTYPE html>
<html>
<head>
    <title>Logout</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #dbe7f1;
            margin: 0;
            padding: 0;
        }

        .container {
            width: 400px;
            margin: 100px auto;
            background-color: #ffffff;
            padding: 30px 25px;
            border-radius: 12px;
            border: 1px solid #ccc;
            box-shadow: 0 6px 15px rgba(0,0,0,0.1);
            text-align: center;
        }

        h2 {
            color: #1e3d59;
            font-size: 24px;
            margin-bottom: 20px;
        }

        p {
            font-size: 16px;
            color: #34495e;
            margin-bottom: 30px;
        }

        .buttons a {
            text-decoration: none;
            color: white;
            padding: 10px 25px;
            border-radius: 6px;
            font-weight: bold;
            transition: background 0.2s;
            margin: 0 10px;
        }

        /* Logout button */
        .logout-btn {
            background-color: #e74c3c;
        }

        .logout-btn:hover {
            background-color: #c0392b;
        }

        /* Login button */
        .login-btn {
            background-color: #3498db;
        }

        .login-btn:hover {
            background-color: #2980b9;
        }

        /* Responsive */
        @media (max-width: 500px) {
            .container {
                width: 90%;
                padding: 20px;
            }

            .buttons {
                display: flex;
                flex-direction: column;
                gap: 10px;
            }

            .buttons a {
                margin: 0;
                display: block;
            }
        }
    </style>
</head>

<body>

<div class="container">
    <h2>Logout</h2>
    <p>You have been successfully logged out.</p>
    <div class="buttons">
       <center> <a href="login.jsp" class="logout-btn">Logout</a></center>
    </div>
</div>

</body>
</html>
