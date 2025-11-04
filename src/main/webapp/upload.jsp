<%@ page import="java.util.List" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="com.mycompany.studymaterialsharing.CategoryDAO" %>
<%@ page session="true" %>
<%
    if (session.getAttribute("userId") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    String userType = (String) session.getAttribute("userType");
    
    List<String[]> categories = new ArrayList<>();
    try {
        categories = CategoryDAO.getAllCategories();
    } catch (Exception e) {
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Upload Material</title>
    <style>
        body { 
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; 
            background: linear-gradient(135deg, #0ea5e9 0%, #06b6d4 100%);
            min-height: 100vh;
            margin: 0;
            padding: 20px;
        }
        .upload-container {
            width: 550px; 
            margin: 40px auto; 
            padding: 40px;
            background: white; 
            border-radius: 15px; 
            box-shadow: 0 8px 30px rgba(0,0,0,0.2);
        }
        .upload-container h2 { 
            text-align: center; 
            margin-bottom: 30px;
            color: #2d3748;
            font-size: 28px;
        }
        .upload-container form input[type="text"],
        .upload-container form textarea,
        .upload-container form select,
        .upload-container form input[type="file"] {
            width: 100%; 
            margin-bottom: 20px; 
            padding: 12px 15px;
            border: 2px solid #e2e8f0; 
            border-radius: 10px;
            font-size: 15px;
            transition: all 0.3s ease;
        }
        .upload-container form input[type="text"]:focus,
        .upload-container form textarea:focus,
        .upload-container form select:focus {
            outline: none;
            border-color: #0ea5e9;
            box-shadow: 0 0 0 3px rgba(14, 165, 233, 0.1);
        }
        .upload-container form input[type="submit"] {
            background: linear-gradient(135deg, #0ea5e9 0%, #06b6d4 100%);
            color: #fff; 
            padding: 14px;
            border: none; 
            border-radius: 10px; 
            cursor: pointer; 
            width: 100%;
            font-size: 16px;
            font-weight: 600;
            transition: all 0.3s ease;
        }
        .upload-container form input[type="submit"]:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(14, 165, 233, 0.4);
        }
    </style>
</head>
<body>
    <div class="upload-container">
        <h2>Upload Study Material</h2>
        
        <% 
            String error = (String) request.getAttribute("error");
            if (error != null) { 
        %>
            <div style="background: #fed7d7; border-left: 4px solid #f56565; padding: 15px; border-radius: 4px; margin-bottom: 20px; color: #c53030;">
                <strong>Error:</strong> <%= error %>
            </div>
        <% } %>
        
        <% if (!"admin".equals(userType)) { %>
            <div style="background: #fff3cd; border-left: 4px solid #ffc107; padding: 15px; border-radius: 4px; margin-bottom: 20px;">
                <h3 style="margin: 0 0 10px 0; color: #856404; font-size: 16px;">Upload Process</h3>
                <ol style="margin: 0; padding-left: 20px; color: #856404; line-height: 1.8;">
                    <li>You upload the file with details</li>
                    <li><strong>Request is sent to Admin for approval</strong></li>
                    <li>Admin reviews your uploaded material</li>
                    <li>After approval, material becomes visible to all users</li>
                    <li><strong>Before approval: No one can see your material</strong></li>
                </ol>
            </div>
        <% } %>
        <form action="UploadServlet" method="post" enctype="multipart/form-data">
            <input type="text" name="title" placeholder="Material Title" required />
            <textarea name="description" placeholder="Description" rows="4"></textarea>
            <select name="categoryId" required>
                <option value="">Select Category</option>
                <%
                    for (String[] cat : categories) {
                %>
                    <option value="<%= cat[0] %>"><%= cat[1] %></option>
                <%
                    }
                %>
            </select>
            <input type="file" name="file" accept=".pdf,.doc,.docx,.ppt,.pptx" required />
            <input type="submit" value="Upload" />
        </form>
    </div>
</body>
</html>
