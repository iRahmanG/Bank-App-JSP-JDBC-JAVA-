<%@ include file="db.jsp" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Login - Bank Management</title>
    <style>
        body { margin:0; padding:0; font-family:Segoe UI; display:flex; justify-content:center; align-items:center; height:100vh; background:linear-gradient(135deg,#0f2027,#203a43,#2c5364); color:white; }
        .box { width:380px; background:rgba(255,255,255,0.1); padding:30px; border-radius:15px; text-align:center; backdrop-filter:blur(10px);}
        input { width:90%; padding:12px; margin:10px 0; border-radius:8px; border:none; }
        .btn { width:90%; padding:12px; background:#00b4db; color:white; border-radius:8px; border:none; font-size:18px; cursor:pointer; }
        .btn:hover{ background:#0083b0; }
    </style>
</head>
<body>
<div class="box">
    <h2>User Login</h2>
    <form method="post">
        <input type="email" name="email" placeholder="Email" required><br>
        <input type="password" name="pass" placeholder="Password" required><br>
        <button type="submit" class="btn">Login</button>
    </form>
    <a href="register.jsp" style="color:white;">Don’t have an account? Register</a>
</div>

<%
if(request.getMethod().equals("POST")){
    String email = request.getParameter("email");
    String pass = request.getParameter("pass");

    try {
        PreparedStatement ps = conn.prepareStatement("SELECT id,name FROM users WHERE email=? AND pass=?");
        ps.setString(1,email);
        ps.setString(2,pass);
        ResultSet rs = ps.executeQuery();

        if(rs.next()){
            session.setAttribute("userId", rs.getInt("id"));
            session.setAttribute("email", email);
            session.setAttribute("name", rs.getString("name"));
            response.sendRedirect("dashboard.jsp");
        } else {
            out.println("<script>alert('Invalid Login');</script>");
        }

    } catch(Exception e){
        out.println("Error: "+e);
    }
}
%>
</body>
</html>
