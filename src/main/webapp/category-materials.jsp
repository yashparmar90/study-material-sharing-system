<%@ page import="java.util.List" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="com.mycompany.studymaterialsharing.StudyMaterial" %>
<%@ page import="com.mycompany.studymaterialsharing.MaterialDAO" %>
<%@ page session="true" %>
<%
    if (session.getAttribute("userId") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    String userType = (String) session.getAttribute("userType");
    String categoryName = request.getParameter("categoryName");
    
    if (categoryName == null) {
        response.sendRedirect("browse-categories.jsp");
        return;
    }
    
    List<StudyMaterial> materials = new ArrayList<>();
    try {
        materials = MaterialDAO.getMaterialsByCategory(categoryName);
    } catch (Exception e) {
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title><%= categoryName %> - Materials</title>
    <style>
        body { 
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; 
            background: linear-gradient(135deg, #0ea5e9 0%, #06b6d4 100%);
            min-height: 100vh;
            margin: 0;
            padding: 20px;
        }
        .container { 
            max-width: 1400px; 
            margin: 0 auto; 
        }
        .header { 
            background: white;
            padding: 25px 30px;
            border-radius: 15px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.15);
            margin-bottom: 30px; 
        }
        .breadcrumb {
            font-size: 14px;
            color: #666;
            margin-bottom: 10px;
        }
        .breadcrumb a {
            color: #0ea5e9;
            text-decoration: none;
        }
        .breadcrumb a:hover {
            text-decoration: underline;
        }
        .category-title {
            display: flex;
            align-items: center;
            gap: 15px;
            margin-bottom: 15px;
        }
        .folder-icon {
            width: 50px;
            height: 40px;
            position: relative;
            display: inline-block;
        }
        
        .folder-icon::before {
            content: '';
            position: absolute;
            width: 50px;
            height: 32px;
            background: #0ea5e9;
            border-radius: 0 6px 6px 6px;
            bottom: 0;
        }
        
        .folder-icon::after {
            content: '';
            position: absolute;
            width: 22px;
            height: 8px;
            background: #0ea5e9;
            border-radius: 6px 6px 0 0;
            top: 0;
            left: 0;
        }
        .category-title h2 {
            margin: 0;
            color: #333;
        }
        .btn { 
            padding: 10px 20px; 
            background: linear-gradient(135deg, #0ea5e9 0%, #06b6d4 100%);
            color: #fff; 
            text-decoration: none; 
            border-radius: 8px;
            display: inline-block;
            margin-top: 10px;
            font-weight: 500;
            transition: all 0.3s ease;
        }
        .btn:hover { 
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(14, 165, 233, 0.4);
        }
        
        .materials-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(320px, 1fr));
            gap: 25px;
        }
        
        .material-card {
            background: white;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            border-left: 5px solid #0ea5e9;
            transition: all 0.3s ease;
        }
        
        .material-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 12px 24px rgba(14, 165, 233, 0.2);
            border-left-color: #0891b2;
        }
        
        .material-title {
            font-size: 20px;
            font-weight: bold;
            color: #333;
            margin-bottom: 15px;
        }
        
        .material-info {
            font-size: 14px;
            color: #666;
            margin-bottom: 10px;
            display: flex;
            align-items: center;
            gap: 8px;
        }
        
        .material-info strong {
            color: #333;
        }
        
        .material-actions {
            margin-top: 20px;
            display: flex;
            gap: 10px;
        }
        
        .btn-view {
            flex: 1;
            background: linear-gradient(135deg, #48bb78 0%, #38a169 100%);
            color: white;
            padding: 12px 20px;
            text-decoration: none;
            border-radius: 8px;
            text-align: center;
            font-weight: 600;
            transition: all 0.3s ease;
        }
        .btn-view:hover { 
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(72, 187, 120, 0.4);
        }
        
        .btn-delete {
            background: linear-gradient(135deg, #f56565 0%, #e53e3e 100%);
            color: white;
            padding: 12px 20px;
            text-decoration: none;
            border-radius: 8px;
            text-align: center;
            font-weight: 600;
            transition: all 0.3s ease;
        }
        .btn-delete:hover { 
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(245, 101, 101, 0.4);
        }
        
        .no-materials {
            background: white;
            padding: 60px;
            text-align: center;
            border-radius: 15px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.15);
        }
        
        .no-materials h3 {
            color: #666;
            margin-bottom: 10px;
        }
        
        .no-materials p {
            color: #999;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <div class="breadcrumb">
                <a href="dashboard.jsp">Dashboard</a> / 
                <a href="browse-categories.jsp">Categories</a> / 
                <%= categoryName %>
            </div>
            
            <div class="category-title">
                <span class="folder-icon"></span>
                <h2><%= categoryName %></h2>
            </div>
            
            <a href="browse-categories.jsp" class="btn">Back to Categories</a>
        </div>
        
        <% if (materials.isEmpty()) { %>
            <div class="no-materials">
                <h3>No materials available</h3>
                <p>There are no study materials in this category yet.</p>
            </div>
        <% } else { %>
            <div class="materials-grid">
                <%
                    for (StudyMaterial m : materials) {
                %>
                <div class="material-card">
                    <div class="material-title"><%= m.getTitle() %></div>
                    
                    <% if (m.getDescription() != null && !m.getDescription().isEmpty()) { %>
                        <div class="material-info">
                            <%= m.getDescription() %>
                        </div>
                    <% } %>
                    
                    <div class="material-info">
                        <strong>Uploaded by:</strong> <%= m.getUploaderName() %>
                    </div>
                    
                    <div class="material-info">
                        <strong>Date:</strong> <%= m.getUploadDate() %>
                    </div>
                    
                    <div class="material-info">
                        <strong>Views:</strong> <%= m.getDownloadCount() %>
                    </div>
                    
                    <div class="material-actions">
                        <a href="view-material.jsp?mid=<%= m.getMaterialId() %>" class="btn-view">View Material</a>
                        <% if ("admin".equals(userType)) { %>
                            <a href="DeleteServlet?mid=<%= m.getMaterialId() %>" class="btn-delete" onclick="return confirm('Are you sure you want to delete this material?');">Delete</a>
                        <% } %>
                    </div>
                </div>
                <%
                    }
                %>
            </div>
        <% } %>
    </div>
</body>
</html>
