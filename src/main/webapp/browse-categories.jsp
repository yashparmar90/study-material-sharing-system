<%@ page import="java.util.List" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="com.mycompany.studymaterialsharing.CategoryDAO" %>
<%@ page import="com.mycompany.studymaterialsharing.MaterialDAO" %>
<%@ page session="true" %>
<%
    if (session.getAttribute("userId") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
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
    <title>Browse by Category</title>
    <style>
        body { 
            font-family: Arial, sans-serif; 
            background: linear-gradient(135deg, #0ea5e9 0%, #06b6d4 100%);
            min-height: 100vh;
            margin: 0;
            padding: 20px;
        }
        .container { 
            max-width: 1200px; 
            margin: 0 auto; 
        }
        .header { 
            background: white;
            padding: 20px 30px;
            border-radius: 10px;
            box-shadow: 0 4px 6px rgba(0,0,0,0.1);
            display: flex; 
            justify-content: space-between; 
            align-items: center; 
            margin-bottom: 30px; 
        }
        .header h2 {
            margin: 0;
            color: #333;
        }
        .btn { 
            padding: 10px 20px; 
            background: #0ea5e9; 
            color: #fff; 
            text-decoration: none; 
            border-radius: 6px;
            transition: background 0.3s;
        }
        .btn:hover { background: #0891b2; }
        
        .categories-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
            gap: 25px;
            margin-top: 20px;
        }
        
        .category-folder {
            background: white;
            border-radius: 12px;
            padding: 30px;
            text-align: center;
            cursor: pointer;
            transition: all 0.3s ease;
            box-shadow: 0 4px 6px rgba(0,0,0,0.1);
            text-decoration: none;
            color: inherit;
            display: block;
        }
        
        .category-folder:hover {
            transform: translateY(-10px);
            box-shadow: 0 8px 20px rgba(0,0,0,0.2);
        }
        
        .folder-icon {
            width: 80px;
            height: 60px;
            margin: 0 auto 15px;
            position: relative;
        }
        
        .folder-icon::before {
            content: '';
            position: absolute;
            width: 80px;
            height: 50px;
            background: #0ea5e9;
            border-radius: 0 8px 8px 8px;
            bottom: 0;
        }
        
        .folder-icon::after {
            content: '';
            position: absolute;
            width: 35px;
            height: 12px;
            background: #0ea5e9;
            border-radius: 8px 8px 0 0;
            top: 0;
            left: 0;
        }
        
        .category-name {
            font-size: 20px;
            font-weight: bold;
            color: #333;
            margin-bottom: 10px;
        }
        
        .category-description {
            font-size: 14px;
            color: #666;
            line-height: 1.5;
        }
        
        .material-count {
            display: inline-block;
            margin-top: 15px;
            padding: 5px 15px;
            background: #cffafe;
            color: #0ea5e9;
            border-radius: 20px;
            font-size: 13px;
            font-weight: bold;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h2>Browse Study Materials by Category</h2>
            <a href="dashboard.jsp" class="btn">Back to Dashboard</a>
        </div>
        
        <div class="categories-grid">
            <%
                for (String[] category : categories) {
                    String categoryId = category[0];
                    String categoryName = category[1];
                    int materialCount = MaterialDAO.getMaterialsByCategory(categoryName).size();
            %>
            <a href="category-materials.jsp?categoryId=<%= categoryId %>&categoryName=<%= java.net.URLEncoder.encode(categoryName, "UTF-8") %>" class="category-folder">
                <div class="folder-icon"></div>
                <div class="category-name"><%= categoryName %></div>
                <span class="material-count"><%= materialCount %> materials</span>
            </a>
            <%
                }
            %>
        </div>
    </div>
</body>
</html>
