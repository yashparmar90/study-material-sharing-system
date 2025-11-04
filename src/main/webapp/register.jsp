<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Register - Study Material Sharing System</title>
    <style>
        body { font-family: Arial, sans-serif; background: #f4f4f4; }
        .register-container {
            width: 400px; margin: 60px auto; padding: 30px;
            background: #fff; border-radius: 8px; box-shadow: 0 2px 5px rgba(0,0,0,0.2);
        }
        .register-container h2 { text-align: center; color: #333; margin-bottom: 20px; }
        .register-container form input[type="text"],
        .register-container form input[type="email"],
        .register-container form input[type="password"],
        .register-container form select {
            width: 100%; padding: 10px; margin-bottom: 15px;
            border: 1px solid #ccc; border-radius: 4px;
        }
        .register-container form input[type="submit"] {
            width: 100%; padding: 10px; background: #0ea5e9;
            border: none; border-radius: 4px; color: #fff;
            font-weight: bold; cursor: pointer;
        }
        .register-container form input[type="submit"]:hover {
            background: #0891b2;
        }
        .links { text-align: center; margin-top: 10px; }
        .links a { color: #0ea5e9; text-decoration: none; }
        .error { color: red; text-align: center; margin-bottom: 10px; }
    </style>
</head>
<body>
    <div class="register-container">
        <h2>Register</h2>
        <%
            String error = (String) request.getAttribute("error");
            if (error != null) {
        %>
            <div class="error"><%= error %></div>
        <%
            }
        %>
        <form action="RegisterServlet" method="post">
            <input type="text" name="fullName" placeholder="Full Name" required />
            <input type="text" name="username" placeholder="Username" required />
            <input type="email" name="email" placeholder="Email" required />
            <input type="password" name="password" placeholder="Password" required />
            <select name="userType" required>
                <option value="">Select Role</option>
                <option value="user">Student/User</option>
                <option value="admin">Teacher/Admin</option>
            </select>
            <input type="submit" value="Register" />
        </form>
        <div class="links">
            <a href="login.jsp">Already have an account? Login</a>
        </div>
    </div>
</body>
</html>
