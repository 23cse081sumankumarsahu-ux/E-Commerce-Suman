<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Home - ECommerce</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
    <style>
        body { background: #f4f7f9; font-family: Arial, sans-serif; }
        .container { max-width: 900px; margin: 30px auto; background: #fff; padding: 25px; border-radius: 10px; box-shadow: 0 4px 15px rgba(0,0,0,0.1); }
        h1,h2,h3 { color:#333; }
        .navbar { background-color:#007bff; padding:10px; margin-bottom:20px; border-radius:6px; }
        .navbar a { color:#fff; margin:0 15px; text-decoration:none; font-weight:bold; }
        .navbar a:hover { text-decoration:underline; }
        .btn { padding:8px 15px; background:#007bff; color:#fff !important; border-radius:4px; text-decoration:none; }
        .btn:hover { background:#0056b3; }
    </style>
</head>
<body>
<div class="container">
    <div class="navbar">
        <a href="index.jsp">Home</a>
        <a href="register.jsp">Register</a>
        <a href="login.jsp">Login</a>
        <a href="ProductServlet">Products</a>
    </div>
    <h1>Welcome to E-Commerce Website</h1>
    <p>This is a demo project using JSP, Servlet & JDBC.</p>
</div>
</body>
</html>
