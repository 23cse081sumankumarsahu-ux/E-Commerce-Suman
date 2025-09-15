<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Register</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
    <style>
        body { background:#f4f7f9; font-family:Arial; }
        .container { max-width:500px; margin:40px auto; background:#fff; padding:30px; border-radius:10px; box-shadow:0 4px 12px rgba(0,0,0,0.1); }
        h2 { margin-bottom:20px; color:#333; }
        .btn { width:100%; background:#007bff; color:#fff; }
        .btn:hover { background:#0056b3; }
    </style>
</head>
<body>
<div class="container">
    <h2>Register</h2>
    <form action="RegisterServlet" method="post">
        <div class="mb-3"><label>Name</label><input type="text" name="name" class="form-control" required></div>
        <div class="mb-3"><label>Email</label><input type="email" name="email" class="form-control" required></div>
        <div class="mb-3"><label>Password</label><input type="password" name="password" class="form-control" required></div>
        <button class="btn btn-primary">Register</button>
    </form>
    <% if(request.getParameter("error")!=null){ %>
        <p class="text-danger mt-2">Registration failed! Try again.</p>
    <% } %>
</div>
</body>
</html>
