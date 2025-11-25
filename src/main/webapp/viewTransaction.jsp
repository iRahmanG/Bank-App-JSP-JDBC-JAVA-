<%@ include file="db.jsp" %>
<%
Object accObj = session.getAttribute("acc_no");
if (accObj == null) {
    response.sendRedirect("login.jsp");
    return;
}

long acc_no = Long.parseLong(accObj.toString());
%>

<!DOCTYPE html>
<html>
<head>
    <title>Transaction History</title>
    <style>
        /* Your CSS remains same */
    </style>
</head>
<body>

<h2>Transaction History</h2>

<table>
    <tr>
        <th>Type</th>
        <th>Amount</th>
        <th>To Account</th>
        <th>Date & Time</th>
    </tr>

<%
try {
    PreparedStatement ps = conn.prepareStatement(
        "SELECT type, amount, to_acc, timestamp FROM transactions WHERE acc_no=? ORDER BY timestamp DESC"
    );
    ps.setLong(1, acc_no);
    ResultSet rs = ps.executeQuery();

    boolean hasData = false;
    while (rs.next()) {
        hasData = true;
%>
<tr>
    <td><%= rs.getString("type") %></td>
    <td>₹ <%= rs.getDouble("amount") %></td>
    <td><%= rs.getLong("to_acc") %></td>
    <td><%= new java.text.SimpleDateFormat("dd-MM-yyyy HH:mm:ss").format(rs.getTimestamp("timestamp")) %></td>
</tr>
<%
    }
    if (!hasData) {
%>
<tr>
    <td colspan="4">No transactions found.</td>
</tr>
<%
    }
} catch(Exception e) {
%>
<tr>
    <td colspan="4">Error: <%= e.getMessage() %></td>
</tr>
<%
}
%>
</table>

<a href="dashboard.jsp" class="btn">Back to Dashboard</a>

</body>
</html>
