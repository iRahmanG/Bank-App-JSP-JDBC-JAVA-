<%@ include file="db.jsp" %>
<%
if(session.getAttribute("email")==null){ response.sendRedirect("login.jsp"); }
%>
<!DOCTYPE html>
<html>
<head>
<title>Deposit Money</title>
<style>
body{ font-family:Segoe UI; background:linear-gradient(135deg,#8e2de2,#4a00e0); display:flex; justify-content:center; align-items:center; height:100vh; color:white; margin:0; }
.card{ background:rgba(255,255,255,0.12); padding:30px; width:380px; border-radius:15px; text-align:center; backdrop-filter:blur(10px);}
input{ width:90%; padding:12px; margin:10px 0; border-radius:8px; border:none; }
.btn{ width:90%; padding:12px; background:#00c6ff; border:none; border-radius:8px; cursor:pointer; font-size:18px; color:black; }
.btn:hover{ background:#0072ff; color:white; }
</style>
</head>
<body>
<div class="card">
<h2>Deposit Money</h2>
<form method="post">
<input type="number" name="amount" placeholder="Enter Amount" required>
<button type="submit" class="btn">Deposit</button>
</form>
<a href="dashboard.jsp" style="color:white;">Back to Dashboard</a>
</div>

<%
if(request.getMethod().equals("POST")){
    String email = (String) session.getAttribute("email");
    double amount = Double.parseDouble(request.getParameter("amount"));

    try{
        // Update balance
        PreparedStatement ps1 = conn.prepareStatement("UPDATE accounts SET balance=balance+? WHERE email=?");
        ps1.setDouble(1,amount);
        ps1.setString(2,email);
        ps1.executeUpdate();

        // Insert transaction
        PreparedStatement ps2 = conn.prepareStatement("INSERT INTO transactions(acc_no,type,amount) VALUES((SELECT acc_no FROM accounts WHERE email=?),'DEPOSIT',?)");
        ps2.setString(1,email);
        ps2.setDouble(2,amount);
        ps2.executeUpdate();

        out.println("<script>alert('Deposit Successful'); location.href='dashboard.jsp';</script>");

    }catch(Exception e){
        out.println("Error: "+e);
    }
}
%>
</body>
</html>
