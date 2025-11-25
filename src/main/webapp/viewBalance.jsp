<%@ include file="db.jsp" %>
<%
if(session.getAttribute("email") == null){
    response.sendRedirect("login.jsp");
}
String email = (String) session.getAttribute("email");
double balance = 0;
try{
    PreparedStatement ps = conn.prepareStatement("SELECT balance FROM accounts WHERE email=?");
    ps.setString(1, email);
    ResultSet rs = ps.executeQuery();
    if(rs.next()){
        balance = rs.getDouble("balance");
    } else {
        out.println("<script>alert('Account not found'); location.href='dashboard.jsp';</script>");
    }
}catch(Exception e){
    out.println("Error: "+e);
}
%>

<!DOCTYPE html>
<html>
<head>
    <title>View Balance</title>
    <style>
        body{ font-family:Segoe UI; display:flex; justify-content:center; align-items:center; height:100vh; background:linear-gradient(135deg,#4568dc,#b06ab3); color:white; margin:0;}
        .card{ background:rgba(255,255,255,0.12); padding:30px; border-radius:15px; text-align:center; backdrop-filter:blur(10px);}
        .btn{ padding:12px 20px; margin-top:20px; border:none; border-radius:8px; background:#00c6ff; color:black; font-size:18px; cursor:pointer;}
        .btn:hover{ background:#0072ff; color:white;}
    </style>
</head>
<body>
<div class="card">
    <h2>Your Account Balance</h2>
    <h1>$<%= balance %></h1>
    <a href="dashboard.jsp"><button class="btn">Back to Dashboard</button></a>
</div>
</body>
</html>
