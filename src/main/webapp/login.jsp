<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Login - Study Material Sharing System</title>
    <style>
        body { font-family: Arial, sans-serif; background: #f4f4f4; }
        .login-container {
            width: 350px; margin: 80px auto; padding: 30px;
            background: #fff; border-radius: 8px; box-shadow: 0 2px 5px rgba(0,0,0,0.2);
        }
        .login-container h2 { text-align: center; color: #333; margin-bottom: 20px; }
        .login-container form input[type="text"],
        .login-container form input[type="password"] {
            width: 100%; padding: 10px; margin-bottom: 15px;
            border: 1px solid #ccc; border-radius: 4px;
        }
        .login-container form input[type="submit"] {
            width: 100%; padding: 10px; background: #0ea5e9;
            border: none; border-radius: 4px; color: #fff;
            font-weight: bold; cursor: pointer;
        }
        .login-container form input[type="submit"]:hover {
            background: #0891b2;
        }
        .links { text-align: center; margin-top: 10px; }
        .links a { color: #0ea5e9; text-decoration: none; }
        .error { color: red; text-align: center; margin-bottom: 10px; }
    </style>
</head>
<body>
    <div class="login-container">
        <h2>Login</h2>
        <%
            String error = (String) request.getAttribute("error");
            if (error != null) {
        %>
            <div class="error"><%= error %></div>
        <%
            }
        %>
        <form action="LoginServlet" method="post">
            <input type="text" name="username" placeholder="Username" required />
            <input type="password" name="password" placeholder="Password" required />
            <input type="submit" value="Login" />
        </form>
        <div class="links">
            <a href="register.jsp">Create an account</a>
        </div>
    </div>
</body>
</html>
