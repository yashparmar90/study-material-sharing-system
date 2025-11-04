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
    List<StudyMaterial> recentMaterials = new ArrayList<>();
    try {
        recentMaterials = MaterialDAO.getRecentMaterials(5);
    } catch (Exception e) {
    }
    
    String success = request.getParameter("success");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Dashboard - Study Material Sharing</title>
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
        .header h2 { color: #2d3748; margin: 0; }
        .materials {
            background: white;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.15);
        }
        .search-sort-container {
            display: flex;
            gap: 15px;
            margin-bottom: 20px;
            align-items: center;
        }
        .search-box {
            flex: 1;
            padding: 12px 18px;
            border: 2px solid #e2e8f0;
            border-radius: 10px;
            font-size: 15px;
            transition: all 0.3s ease;
        }
        .search-box:focus {
            outline: none;
            border-color: #0ea5e9;
            box-shadow: 0 0 0 3px rgba(14, 165, 233, 0.1);
        }
        .sort-select {
            padding: 12px 18px;
            border: 2px solid #e2e8f0;
            border-radius: 10px;
            font-size: 15px;
            background: white;
            cursor: pointer;
            transition: all 0.3s ease;
        }
        .sort-select:focus {
            outline: none;
            border-color: #0ea5e9;
            box-shadow: 0 0 0 3px rgba(14, 165, 233, 0.1);
        }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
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
        .btn { 
            padding: 10px 20px; 
            background: linear-gradient(135deg, #0ea5e9 0%, #06b6d4 100%);
            color: #fff; 
            text-decoration: none; 
            border-radius: 8px;
            transition: all 0.3s ease;
            display: inline-block;
            font-weight: 500;
        }
        .btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(14, 165, 233, 0.4);
        }
        .btn-delete { 
            color: #e53e3e; 
            text-decoration: none; 
            margin-left: 10px;
            padding: 8px 15px;
            border-radius: 6px;
            transition: all 0.3s ease;
        }
        .btn-delete:hover { 
            background: #fff5f5;
            color: #c53030;
        }
        .no-results {
            text-align: center;
            padding: 40px;
            color: #999;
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
    </style>
</head>
<body>
    <div class="container">
        <% if ("uploaded".equals(success)) { %>
            <div class="alert alert-success">Material uploaded and approved successfully!</div>
        <% } else if ("pending".equals(success)) { %>
            <div class="alert alert-success">Material uploaded successfully! It will be visible after admin approval.</div>
        <% } %>
        
        <div class="header">
            <h2>Welcome, <%= fullName %>! <% if ("admin".equals(userType)) { %><span style="color: #0891b2; background: #cffafe; padding: 4px 12px; border-radius: 20px; font-size: 14px; margin-left: 10px;">Admin</span><% } %></h2>
            <div>
                <a href="upload.jsp" class="btn">Upload Material</a>
                <% if ("admin".equals(userType)) { %>
                    <a href="pending-materials.jsp" class="btn" style="background: linear-gradient(135deg, #f6ad55 0%, #f59e0b 100%);">Pending Approvals</a>
                <% } %>
                <a href="browse-categories.jsp" class="btn">Browse Materials</a>
                <a href="LogoutServlet" class="btn">Logout</a>
            </div>
        </div>
        
        <div class="materials">
            <h3>Recent Materials</h3>
            
            <div class="search-sort-container">
                <input type="text" id="searchBox" class="search-box" placeholder="Search by title, category, or uploader..." onkeyup="filterTable()">
                <select id="sortSelect" class="sort-select" onchange="sortTable()">
                    <option value="">Sort by...</option>
                    <option value="title">Title (A-Z)</option>
                    <option value="title-desc">Title (Z-A)</option>
                    <option value="category">Category (A-Z)</option>
                    <option value="date">Date (Newest First)</option>
                    <option value="date-old">Date (Oldest First)</option>
                </select>
            </div>
            
            <table id="materialsTable">
                <tr>
                    <th>Title</th>
                    <th>Category</th>
                    <th>Uploader</th>
                    <th>Date</th>
                    <th>Actions</th>
                </tr>
                <%
                    for (StudyMaterial mat : recentMaterials) {
                %>
                <tr>
                    <td><%= mat.getTitle() %></td>
                    <td><%= mat.getCategoryName() %></td>
                    <td><%= mat.getUploaderName() %></td>
                    <td><%= mat.getUploadDate() %></td>
                    <td>
                        <a href="view-material.jsp?mid=<%= mat.getMaterialId() %>">View</a>
                    </td>
                </tr>
                <%
                    }
                %>
            </table>
        </div>
    </div>
    
    <script>
        function filterTable() {
            const searchValue = document.getElementById('searchBox').value.toLowerCase();
            const table = document.getElementById('materialsTable');
            const rows = table.getElementsByTagName('tr');
            
            let visibleCount = 0;
            
            for (let i = 1; i < rows.length; i++) {
                const row = rows[i];
                const title = row.cells[0].textContent.toLowerCase();
                const category = row.cells[1].textContent.toLowerCase();
                const uploader = row.cells[2].textContent.toLowerCase();
                
                if (title.includes(searchValue) || category.includes(searchValue) || uploader.includes(searchValue)) {
                    row.style.display = '';
                    visibleCount++;
                } else {
                    row.style.display = 'none';
                }
            }
        }
        
        function sortTable() {
            const sortValue = document.getElementById('sortSelect').value;
            if (!sortValue) return;
            
            const table = document.getElementById('materialsTable');
            const tbody = table.getElementsByTagName('tbody')[0] || table;
            const rows = Array.from(tbody.getElementsByTagName('tr')).slice(1);
            
            rows.sort((a, b) => {
                let aValue, bValue;
                
                switch(sortValue) {
                    case 'title':
                        aValue = a.cells[0].textContent.toLowerCase();
                        bValue = b.cells[0].textContent.toLowerCase();
                        return aValue.localeCompare(bValue);
                        
                    case 'title-desc':
                        aValue = a.cells[0].textContent.toLowerCase();
                        bValue = b.cells[0].textContent.toLowerCase();
                        return bValue.localeCompare(aValue);
                        
                    case 'category':
                        aValue = a.cells[1].textContent.toLowerCase();
                        bValue = b.cells[1].textContent.toLowerCase();
                        return aValue.localeCompare(bValue);
                        
                    case 'date':
                        aValue = new Date(a.cells[3].textContent);
                        bValue = new Date(b.cells[3].textContent);
                        return bValue - aValue;
                        
                    case 'date-old':
                        aValue = new Date(a.cells[3].textContent);
                        bValue = new Date(b.cells[3].textContent);
                        return aValue - bValue;
                        
                    default:
                        return 0;
                }
            });
            
            const headerRow = tbody.getElementsByTagName('tr')[0];
            tbody.innerHTML = '';
            tbody.appendChild(headerRow);
            rows.forEach(row => tbody.appendChild(row));
        }
    </script>
</body>
</html>
