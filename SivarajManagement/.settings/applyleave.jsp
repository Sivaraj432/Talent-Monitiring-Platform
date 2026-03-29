<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Apply Leave</title>

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            font-family: Arial, sans-serif;
            background: linear-gradient(135deg, #e9eff5, #f6f8fb);
            min-height: 100vh;
            margin: 0;
            padding: 0;
        }

        .container {
            width: 50%;
            margin: 60px auto;
            background: #ffffff;
            padding: 35px;
            border-radius: 12px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.12);
        }

        h2 {
            text-align: center;
            margin-bottom: 30px;
            color: #2c3e50;
        }

        .form-group {
            margin-bottom: 20px;
        }

        label {
            display: block;
            margin-bottom: 6px;
            font-weight: 600;
            color: #34495e;
        }

        input,
        select,
        textarea {
            width: 100%;
            padding: 12px;
            border-radius: 8px;
            border: 1px solid #ccc;
            font-size: 14px;
            transition: border 0.2s, box-shadow 0.2s;
        }

        input:focus,
        select:focus,
        textarea:focus {
            outline: none;
            border-color: #3498db;
            box-shadow: 0 0 0 2px rgba(52,152,219,0.2);
        }

        textarea {
            resize: none;
            height: 100px;
        }

        .btn-group {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-top: 30px;
        }

        .btn {
            padding: 12px 26px;
            border: none;
            border-radius: 8px;
            font-size: 14px;
            cursor: pointer;
            font-weight: bold;
            transition: background 0.2s, transform 0.1s;
        }

        .btn:active {
            transform: scale(0.97);
        }

        .apply-btn {
            background: #2ecc71;
            color: white;
        }

        .apply-btn:hover {
            background: #27ae60;
        }

        .back-btn {
            background: #2c3e50;
            color: white;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            justify-content: center;
        }

        .back-btn:hover {
            background: #1f2d3a;
        }

        /* Responsive */
        @media (max-width: 768px) {
            .container {
                width: 90%;
                margin: 30px auto;
            }

            .btn-group {
                flex-direction: column;
                gap: 15px;
            }

            .btn {
                width: 100%;
            }
        }
    </style>
</head>

<body>

<div class="container">
    <h2>Apply Leave</h2>

    <form>
        <div class="form-group">
            <label>Leave Type</label>
            <select>
                <option>Casual Leave</option>
                <option>Sick Leave</option>
                <option>Emergency Leave</option>
            </select>
        </div>

        <div class="form-group">
            <label>From Date</label>
            <input type="date">
        </div>

        <div class="form-group">
            <label>To Date</label>
            <input type="date">
        </div>

        <div class="form-group">
            <label>Reason</label>
            <textarea placeholder="Enter reason for leave"></textarea>
        </div>

        <div class="btn-group">
            <button type="submit" class="btn apply-btn">Apply Leave</button>
            <a href="dashboard.html" class="btn back-btn">← Back to Dashboard</a>
        </div>
    </form>
</div>

</body>
</html>
