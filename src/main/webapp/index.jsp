<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Bank Management System</title>
    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: "Segoe UI";
            background: linear-gradient(135deg, #004e92, #000428);
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            color: white;
        }
        .container {
            background: rgba(255,255,255,0.1);
            padding: 40px;
            width: 420px;
            border-radius: 15px;
            text-align: center;
            box-shadow: 0 0 25px rgba(0,0,0,0.3);
            backdrop-filter: blur(8px);
        }
        h2 { margin-bottom: 25px; font-size: 28px; }
        .btn {
            display: block;
            margin: 15px auto;
            width: 80%;
            padding: 12px;
            font-size: 18px;
            color: white;
            background: #007bff;
            text-decoration: none;
            border-radius: 8px;
            transition: 0.3s;
        }
        .btn:hover { background: #0056b3; transform: scale(1.05); }
        .footer { margin-top: 20px; font-size: 13px; opacity: 0.7; }
    </style>
</head>
<body>
<div class="container">
    <h2>Welcome to Bank Management System</h2>
    <a href="register.jsp" class="btn">Register</a>
    <a href="login.jsp" class="btn">Login</a>
    <div class="footer">© 2025 Bank Management</div>
</div>
</body>
</html>
