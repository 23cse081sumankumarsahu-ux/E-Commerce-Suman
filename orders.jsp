<%@ page import="java.sql.*" %>
<%@ page import="com.ecommerce.util.DBConnection" %>
<%@ page session="true" %>
<!DOCTYPE html>
<html>
<head>
    <title>Your Orders</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
    <style>
        body { background:#f4f7f9; font-family:Arial; }
        .container { max-width:900px; margin:30px auto; background:#fff; padding:25px; border-radius:10px; }
        table { margin-top:20px; }
    </style>
</head>
<body>
<div class="container">
    <h2>Your Orders</h2>
    <%
        Integer userId = (Integer) session.getAttribute("userId");
        if (userId == null) { response.sendRedirect("login.jsp"); return; }
        Connection con = DBConnection.getConnection();
        PreparedStatement ps = con.prepareStatement("SELECT * FROM orders WHERE user_id=? ORDER BY created_at DESC");
        ps.setInt(1, userId);
        ResultSet rs = ps.executeQuery();
    %>
    <table class="table table-bordered">
        <tr><th>Order ID</th><th>Total</th><th>Date</th></tr>
        <% while (rs.next()) { %>
        <tr>
            <td><%=rs.getInt("id")%></td>
            <td>?<%=rs.getDouble("total")%></td>
            <td><%=rs.getTimestamp("created_at")%></td>
        </tr>
        <% } %>
    </table>
</div>
</body>
</html>
