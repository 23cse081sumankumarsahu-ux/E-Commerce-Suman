<%@ page import="java.util.*" %>
<%@ page session="true" %>
<!DOCTYPE html>
<html>
<head>
    <title>Products</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
    <style>
        body { background:#f4f7f9; font-family:Arial; }
        .container { max-width:900px; margin:30px auto; background:#fff; padding:25px; border-radius:10px; }
        .navbar { background:#007bff; padding:10px; border-radius:6px; margin-bottom:20px; }
        .navbar a { color:#fff; margin:0 15px; text-decoration:none; font-weight:bold; }
        .navbar a:hover { text-decoration:underline; }
        table { margin-top:20px; }
    </style>
</head>
<body>
<div class="container">
    <div class="navbar">
        <a href="ProductServlet">Products</a>
        <a href="cart.jsp">Cart</a>
        <a href="orders.jsp">Orders</a>
    </div>
    <h2>Available Products</h2>
    <table class="table table-bordered">
        <tr><th>Name</th><th>Price</th><th>Description</th><th>Stock</th><th></th></tr>
        <%
            List<Map<String,Object>> products = (List<Map<String,Object>>) request.getAttribute("products");
            if (products != null) {
                for (Map<String,Object> p : products) {
        %>
        <tr>
            <td><%=p.get("name")%></td>
            <td>?<%=p.get("price")%></td>
            <td><%=p.get("description")%></td>
            <td><%=p.get("stock")%></td>
            <td>
                <form action="CartServlet" method="post" class="d-flex">
                    <input type="hidden" name="productId" value="<%=p.get("id")%>">
                    <input type="number" name="quantity" value="1" min="1" class="form-control me-2" style="width:70px;">
                    <button class="btn btn-primary btn-sm">Add</button>
                </form>
            </td>
        </tr>
        <% } } %>
    </table>
</div>
</body>
</html>
