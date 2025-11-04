<%@ page import="java.util.List" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="com.mycompany.studymaterialsharing.StudyMaterial" %>
<%@ page import="com.mycompany.studymaterialsharing.MaterialDAO" %>
<%@ page session="true" %>
<%
    Integer userId = (Integer) session.getAttribute("userId");
    String fullName = (String) session.getAttribute("fullName");
    String userType = (String) session.getAttribute("userType");
    
    if (userId == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    if (!"admin".equals(userType)) {
        response.sendRedirect("dashboard.jsp?error=unauthorized");
        return;
    }
    
    List<StudyMaterial> pendingMaterials = new ArrayList<>();
    try {
        pendingMaterials = MaterialDAO.getPendingMaterials();
    } catch (Exception e) {
    }
    
    String success = request.getParameter("success");
    String error = request.getParameter("error");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Pending Materials - Admin</title>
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
        .alert { 
            padding: 15px 20px; 
            margin-bottom: 20px; 
            border-radius: 10px;
            border-left: 4px solid;
            font-weight: 500;
        }
        .alert-success { 
            background: #d4edda; 
            color: #155724;
            border-color: #28a745;
        }
        .alert-error { 
            background: #f8d7da; 
            color: #721c24;
            border-color: #dc3545;
        }
        table { 
            width: 100%; 
            border-collapse: collapse; 
            background: white;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        }
        th, td { padding: 15px; border-bottom: 1px solid #e2e8f0; text-align: left; }
        th { 
            background: linear-gradient(135deg, #0ea5e9 0%, #06b6d4 100%);
            color: #fff;
            font-weight: 600;
            text-transform: uppercase;
            font-size: 13px;
            letter-spacing: 0.5px;
        }
        tr:hover { background: #f7fafc; }
        .btn-approve { 
            background: linear-gradient(135deg, #48bb78 0%, #38a169 100%);
            color: #fff; 
            padding: 8px 16px; 
            border: none; 
            border-radius: 8px; 
            cursor: pointer; 
            margin-right: 8px;
            font-weight: 500;
            transition: all 0.3s ease;
        }
        .btn-reject { 
            background: linear-gradient(135deg, #f56565 0%, #e53e3e 100%);
            color: #fff; 
            padding: 8px 16px; 
            border: none; 
            border-radius: 8px; 
            cursor: pointer;
            font-weight: 500;
            transition: all 0.3s ease;
        }
        .btn-approve:hover { 
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(72, 187, 120, 0.4);
        }
        .btn-reject:hover { 
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(245, 101, 101, 0.4);
        }
        .no-materials { 
            text-align: center; 
            padding: 60px; 
            color: #718096;
            background: white;
            border-radius: 15px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.15);
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <div>
                <h2>Pending Material Approvals</h2>
                <p style="color: #666; margin: 5px 0 0 0;">Logged in as: <strong><%= fullName %></strong> (Admin)</p>
            </div>
            <a href="dashboard.jsp" class="btn">Back to Dashboard</a>
        </div>
        
        <% if (success != null) { %>
            <div class="alert alert-success">
                Material <%= success %> successfully!
            </div>
        <% } %>
        
        <% if (error != null) { %>
            <div class="alert alert-error">
                Failed to process the request. Please try again.
            </div>
        <% } %>
        
        <% if (pendingMaterials.isEmpty()) { %>
            <div class="no-materials">
                <h3>No pending materials</h3>
                <p>All upload requests have been reviewed.</p>
            </div>
        <% } else { %>
            <div style="background: #fff3cd; padding: 12px; border-radius: 4px; margin-bottom: 15px; border-left: 4px solid #ffc107;">
                <strong><%= pendingMaterials.size() %> upload request(s) waiting for your approval</strong>
            </div>
            <table>
                <tr>
                    <th>Title</th>
                    <th>Description</th>
                    <th>Category</th>
                    <th>Uploaded By</th>
                    <th>Upload Date</th>
                    <th>File Name</th>
                    <th>Actions</th>
                </tr>
                <%
                    for (StudyMaterial m : pendingMaterials) {
                %>
                <tr>
                    <td><%= m.getTitle() %></td>
                    <td><%= m.getDescription() != null ? m.getDescription() : "N/A" %></td>
                    <td><%= m.getCategoryName() %></td>
                    <td><%= m.getUploaderName() %></td>
                    <td><%= m.getUploadDate() %></td>
                    <td><%= m.getFileName() %></td>
                    <td>
                        <form action="ApprovalServlet" method="post" style="display: inline;">
                            <input type="hidden" name="materialId" value="<%= m.getMaterialId() %>" />
                            <input type="hidden" name="action" value="approve" />
                            <button type="submit" class="btn-approve" onclick="return confirm('Approve this material?');">Approve</button>
                        </form>
                        <form action="ApprovalServlet" method="post" style="display: inline;">
                            <input type="hidden" name="materialId" value="<%= m.getMaterialId() %>" />
                            <input type="hidden" name="action" value="reject" />
                            <button type="submit" class="btn-reject" onclick="return confirm('Reject this material?');">Reject</button>
                        </form>
                    </td>
                </tr>
                <%
                    }
                %>
            </table>
        <% } %>
    </div>
</body>
</html>
