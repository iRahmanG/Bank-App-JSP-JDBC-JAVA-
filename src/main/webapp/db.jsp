<%@ page import="java.sql.*" %>
<%
    Connection conn = null;
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/db_bank",
            "root",
            "MySQL24"
        );
    } catch (Exception e) {
        out.println("DB Error: " + e);
    }
%>
