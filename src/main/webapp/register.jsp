<%@ include file="db.jsp" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Register - Bank Management</title>
    <style>
        body { margin:0; padding:0; font-family:Segoe UI; display:flex; justify-content:center; align-items:center; height:100vh; background:linear-gradient(135deg,#4568dc,#b06ab3); color:white; }
        .card { width:400px; background:rgba(255,255,255,0.12); padding:30px; border-radius:15px; backdrop-filter:blur(8px); text-align:center; box-shadow:0 0 20px rgba(0,0,0,0.3); }
        input { width:90%; padding:12px; margin:10px 0; border-radius:8px; border:none; }
        .btn { width:90%; padding:12px; background:#007bff; border-radius:8px; color:white; border:none; font-size:18px; cursor:pointer; margin-top:10px; }
        .btn:hover { background:#0056b3; }
    </style>
</head>
<body>
<div class="card">
    <h2>Create Account</h2>
    <form method="post">
        <input type="text" name="name" placeholder="Full Name" required><br>
        <input type="email" name="email" placeholder="Email" required><br>
        <input type="password" name="pass" placeholder="Password" required><br>
        <button type="submit" class="btn">Register</button>
    </form>
    <a href="login.jsp" style="color:white;">Already have an account? Login</a>
</div>

<%
if(request.getMethod().equals("POST")){
    String name = request.getParameter("name");
    String email = request.getParameter("email");
    String pass = request.getParameter("pass");

    try {
        // Insert into users table
        PreparedStatement ps = conn.prepareStatement("INSERT INTO users(name,email,pass) VALUES(?,?,?)", Statement.RETURN_GENERATED_KEYS);
        ps.setString(1,name);
        ps.setString(2,email);
        ps.setString(3,pass);
        int row = ps.executeUpdate();

        if(row > 0){
            // Get generated user id
            ResultSet rs = ps.getGeneratedKeys();
            int userId = 0;
            if(rs.next()) userId = rs.getInt(1);

            // Create account with 0 balance
            PreparedStatement ps2 = conn.prepareStatement("INSERT INTO accounts(acc_no,name,email,balance) VALUES(?,?,?,?)");
            long accNo = 1000000000L + (long)(Math.random()*899999999L);
            ps2.setLong(1, accNo);
            ps2.setString(2,name);
            ps2.setString(3,email);
            ps2.setDouble(4,0);
            ps2.executeUpdate();

            out.println("<script>alert('Registration Successful'); location.href='login.jsp';</script>");
        } else {
            out.println("<script>alert('Registration Failed');</script>");
        }

    } catch(Exception e){
        out.println("Error: "+e);
    }
}
%>
</body>
</html>
