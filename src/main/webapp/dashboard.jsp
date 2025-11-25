<%@ include file="db.jsp" %>
<%
if(session.getAttribute("userId")==null){
    response.sendRedirect("login.jsp");
}
%>
<!DOCTYPE html>
<html>
<head>
    <title>Dashboard</title>
    <style>
        * { margin:0; padding:0; box-sizing:border-box; font-family:"Segoe UI", sans-serif; }
        body {
            background: linear-gradient(135deg, #1e3c72, #2a5298);
            min-height: 100vh;
            color: #fff;
        }

        /* Header with logout */
        header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 20px 40px;
            background: rgba(255,255,255,0.15);
            backdrop-filter: blur(10px);
            border-bottom-left-radius: 15px;
            border-bottom-right-radius: 15px;
        }

        header h2 {
            font-size: 1.8em;
        }

        .logout-btn {
            padding: 10px 20px;
            background: #ff4d4d;
            color: white;
            text-decoration: none;
            font-weight: bold;
            border-radius: 8px;
            transition: 0.3s;
        }

        .logout-btn:hover {
            background: #e60000;
        }

        /* Dashboard cards */
        .dashboard {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 20px;
            width: 90%;
            max-width: 1000px;
            margin: 40px auto;
        }

        .card {
            background: rgba(255,255,255,0.15);
            padding: 30px 20px;
            border-radius: 15px;
            backdrop-filter: blur(10px);
            text-align: center;
            transition: transform 0.3s, background 0.3s;
            cursor: pointer;
        }

        .card:hover {
            transform: translateY(-8px);
            background: rgba(0,198,255,0.3);
        }

        .card a {
            text-decoration: none;
            color: black;
            font-weight: bold;
            font-size: 1.1em;
            display: block;
        }

        /* Responsive */
        @media(max-width:480px){
            header { flex-direction: column; gap: 10px; padding: 15px 20px; }
            .dashboard { margin: 20px auto; gap: 15px; }
        }
    </style>
</head>
<body>
    <header>
        <h2>Welcome, <%= session.getAttribute("name") %></h2>
        <a href="logout.jsp" class="logout-btn">Logout</a>
    </header>

    <div class="dashboard">
        <div class="card"><a href="deposit.jsp">Deposit Money</a></div>
        <div class="card"><a href="withdraw.jsp">Withdraw Money</a></div>
        <div class="card"><a href="viewBalance.jsp">View Balance</a></div>
        <div class="card"><a href="viewTransaction.jsp">Transaction History</a></div>
    </div>
</body>
</html>
