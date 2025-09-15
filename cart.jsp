<%@ page import="java.sql.*" %>
<%@ page import="com.ecommerce.util.DBConnection" %>
<%@ page session="true" %>
<!DOCTYPE html>
<html>
<head>
    <title>Cart</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
    <style>
        body { background:#f4f7f9; font-family:Arial; }
        .container { max-width:900px; margin:30px auto; background:#fff; padding:25px; border-radius:10px; }
        table { margin-top:20px; }
        h4 { margin-top:20px; }
    </style>
</head>
<body>
<div class="container">
    <h2>Your Cart</h2>
    <%
        Integer userId = (Integer) session.getAttribute("userId");
        if (userId == null) { response.sendRedirect("login.jsp"); return; }
        Connection con = DBConnection.getConnection();
        PreparedStatement ps = con.prepareStatement(
            "SELECT c.id as cart_id, p.name, p.price, c.quantity FROM cart c JOIN products p ON c.product_id=p.id WHERE c.user_id=?"
        );
        ps.setInt(1, userId);
        ResultSet rs = ps.executeQuery();
        double total = 0;
    %>
    <table class="table table-striped">
        <tr><th>Product</th><th>Price</th><th>Qty</th><th>Subtotal</th><th></th></tr>
        <%
            while (rs.next()) {
                double price = rs.getDouble("price");
                int qty = rs.getInt("quantity");
                double subtotal = price * qty;
                total += subtotal;
        %>
        <tr>
            <td><%=rs.getString("name")%></td>
            <td>?<%=price%></td>
            <td><%=qty%></td>
            <td>?<%=subtotal%></td>
            <td><a class="btn btn-danger btn-sm" href="CartServlet?action=remove&id=<%=rs.getInt("cart_id")%>">Remove</a></td>
        </tr>
        <% } %>
    </table>
    <h4>Total: ?<%= total %></h4>
    <form action="OrderServlet" method="post">
        <button class="btn btn-primary">Place Order</button>
    </form>
</div>
</body>
</html>
