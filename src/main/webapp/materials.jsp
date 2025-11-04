<%@ page import="java.util.List" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="com.mycompany.studymaterialsharing.StudyMaterial" %>
<%@ page import="com.mycompany.studymaterialsharing.MaterialDAO" %>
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
    <title>All Study Materials</title>
    <style>
        body { 
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; 
            background: linear-gradient(135deg, #0ea5e9 0%, #06b6d4 100%);
            min-height: 100vh;
            margin: 0;
            padding: 20px;
        }
        .container { width: 90%; max-width: 1400px; margin: 0 auto; }
        .header { 
            display: flex; 
            justify-content: space-between; 
            align-items: center; 
            background: white;
            padding: 25px 30px;
            border-radius: 15px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.15);
            margin-bottom: 30px;
        }
        .btn { 
            padding: 10px 20px; 
            background: linear-gradient(135deg, #0ea5e9 0%, #06b6d4 100%);
            color: #fff; 
            text-decoration: none; 
            border-radius: 8px;
            transition: all 0.3s ease;
            font-weight: 500;
        }
        .btn:hover { 
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(14, 165, 233, 0.4);
        }
        
        .category-section { margin-bottom: 40px; }
        .category-header {
            background: linear-gradient(135deg, #0ea5e9 0%, #06b6d4 100%);
            color: white;
            padding: 20px 25px;
            border-radius: 12px 12px 0 0;
            font-size: 22px;
            font-weight: 600;
            letter-spacing: 0.5px;
        }
        .materials-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(320px, 1fr));
            gap: 25px;
            padding: 30px;
            background: white;
            border-radius: 0 0 12px 12px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.15);
        }
        .material-card {
            background: #f7fafc;
            padding: 25px;
            border-radius: 12px;
            border-left: 5px solid #0ea5e9;
            transition: all 0.3s ease;
            box-shadow: 0 2px 8px rgba(0,0,0,0.08);
        }
        .material-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 12px 24px rgba(14, 165, 233, 0.2);
            border-left-color: #0891b2;
        }
        .material-title {
            font-size: 18px;
            font-weight: bold;
            color: #333;
            margin-bottom: 10px;
        }
        .material-info {
            font-size: 14px;
            color: #666;
            margin-bottom: 8px;
        }
        .material-actions {
            margin-top: 15px;
            display: flex;
            gap: 10px;
        }
        .btn-view {
            background: linear-gradient(135deg, #48bb78 0%, #38a169 100%);
            color: white;
            padding: 10px 18px;
            text-decoration: none;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 500;
            transition: all 0.3s ease;
        }
        .btn-view:hover { 
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(72, 187, 120, 0.4);
        }
        .btn-delete {
            background: linear-gradient(135deg, #f56565 0%, #e53e3e 100%);
            color: white;
            padding: 10px 18px;
            text-decoration: none;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 500;
            transition: all 0.3s ease;
        }
        .btn-delete:hover { 
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(245, 101, 101, 0.4);
        }
        .no-materials {
            padding: 50px;
            text-align: center;
            color: #718096;
            background: white;
            border-radius: 0 0 12px 12px;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h2>All Study Materials</h2>
            <a href="dashboard.jsp" class="btn">Back to Dashboard</a>
        </div>
        
        <%
            for (String[] category : categories) {
                String categoryName = category[1];
                List<StudyMaterial> materials = MaterialDAO.getMaterialsByCategory(categoryName);
        %>
        
        <div class="category-section">
            <div class="category-header">
                <%= categoryName %>
            </div>
            
            <% if (materials.isEmpty()) { %>
                <div class="no-materials">
                    No materials available in this category yet.
                </div>
            <% } else { %>
                <div class="materials-grid">
                    <%
                        for (StudyMaterial m : materials) {
                    %>
                    <div class="material-card">
                        <div class="material-title"><%= m.getTitle() %></div>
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
                            <a href="view-material.jsp?mid=<%= m.getMaterialId() %>" class="btn-view">View</a>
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
        
        <%
            }
        %>
    </div>
</body>
</html>
