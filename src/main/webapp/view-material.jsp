<%@ page import="com.mycompany.studymaterialsharing.StudyMaterial" %>
<%@ page import="com.mycompany.studymaterialsharing.MaterialDAO" %>
<%@ page session="true" %>
<%
    if (session.getAttribute("userId") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    String midParam = request.getParameter("mid");
    if (midParam == null) {
        response.sendRedirect("dashboard.jsp");
        return;
    }
    
    int materialId = Integer.parseInt(midParam);
    StudyMaterial material = MaterialDAO.getMaterialById(materialId);
    
    if (material == null) {
        response.sendRedirect("dashboard.jsp?error=notfound");
        return;
    }
    
    String fileName = material.getFileName().toLowerCase();
    boolean isPdf = fileName.endsWith(".pdf");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>View: <%= material.getTitle() %></title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: Arial, sans-serif;
            background: #f4f4f4;
            overflow: hidden;
        }
        
        .viewer-container {
            display: flex;
            flex-direction: column;
            height: 100vh;
        }
        
        .viewer-header {
            background: linear-gradient(135deg, #0ea5e9 0%, #06b6d4 100%);
            color: white;
            padding: 12px 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 2px 10px rgba(0,0,0,0.15);
            border-bottom: 3px solid #0891b2;
        }
        
        .viewer-header-left {
            display: flex;
            align-items: center;
            gap: 15px;
            flex: 1;
        }
        
        .document-icon {
            width: 40px;
            height: 28px;
            background: rgba(255, 255, 255, 0.2);
            border-radius: 6px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 11px;
            font-weight: bold;
            border: 1px solid rgba(255, 255, 255, 0.3);
            letter-spacing: 1px;
        }
        
        .viewer-header h2 {
            font-size: 17px;
            font-weight: 500;
            margin: 0;
            overflow: hidden;
            text-overflow: ellipsis;
            white-space: nowrap;
            max-width: 600px;
        }
        
        .btn-back {
            background: rgba(255, 255, 255, 0.2);
            color: white;
            padding: 8px 18px;
            text-decoration: none;
            border-radius: 6px;
            font-weight: 500;
            font-size: 14px;
            transition: all 0.3s ease;
            border: 1px solid rgba(255, 255, 255, 0.3);
            display: flex;
            align-items: center;
            gap: 6px;
        }
        
        .btn-back:hover {
            background: rgba(255, 255, 255, 0.3);
            transform: translateX(-2px);
        }
        
        .viewer-content {
            flex: 1;
            background: #e0e0e0;
            position: relative;
            overflow: hidden;
        }
        
        .document-frame {
            width: 100%;
            height: 100%;
            border: none;
            background: white;
        }
        
        .no-pdf-message {
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            height: 100%;
            color: #666;
            padding: 40px;
            text-align: center;
        }
        
        .no-pdf-message h3 {
            margin-bottom: 15px;
            color: #333;
        }
        
        .no-pdf-message p {
            margin-bottom: 10px;
            line-height: 1.6;
        }
        
        /* Disable right-click context menu */
        .viewer-content {
            -webkit-user-select: none;
            -moz-user-select: none;
            -ms-user-select: none;
            user-select: none;
        }
        
        /* Overlay to prevent direct interaction with iframe */
        .protection-overlay {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            z-index: 1;
            pointer-events: none;
        }
    </style>
</head>
<body>
    <div class="viewer-container">
        <div class="viewer-header">
            <div class="viewer-header-left">
                <span class="document-icon">DOC</span>
                <h2><%= material.getTitle() %></h2>
            </div>
            <a href="dashboard.jsp" class="btn-back">
                <span>&larr;</span>
                <span>Back to Dashboard</span>
            </a>
        </div>
        
        <div class="viewer-content" oncontextmenu="return false;">
            <% if (isPdf) { %>
                <iframe 
                    src="ViewServlet?mid=<%= materialId %>#toolbar=0&navpanes=0&scrollbar=1" 
                    class="document-frame"
                    id="pdfFrame">
                </iframe>
                <div class="protection-overlay"></div>
            <% } else { %>
                <div class="no-pdf-message">
                    <h3>⚠️ Document Preview Not Available</h3>
                    <p><strong>File:</strong> <%= material.getFileName() %></p>
                    <p>This file format (<%= fileName.substring(fileName.lastIndexOf(".")) %>) cannot be previewed directly in the browser.</p>
                    <p><strong>Supported format for viewing:</strong> PDF files only</p>
                    <p>Please contact the administrator to convert this material to PDF format for online viewing.</p>
                </div>
            <% } %>
        </div>
    </div>
    
    <script>
        // Disable right-click
        document.addEventListener('contextmenu', function(e) {
            e.preventDefault();
            return false;
        });
        
        // Disable common keyboard shortcuts for saving/printing
        document.addEventListener('keydown', function(e) {
            // Ctrl+S (Save)
            if (e.ctrlKey && e.key === 's') {
                e.preventDefault();
                return false;
            }
            // Ctrl+P (Print)
            if (e.ctrlKey && e.key === 'p') {
                e.preventDefault();
                alert('Printing is disabled for this document.');
                return false;
            }
            // F12 (Developer tools)
            if (e.key === 'F12') {
                e.preventDefault();
                return false;
            }
            // Ctrl+Shift+I (Developer tools)
            if (e.ctrlKey && e.shiftKey && e.key === 'I') {
                e.preventDefault();
                return false;
            }
        });
        
        // Disable text selection
        document.onselectstart = function() {
            return false;
        };
        
        // Track view count after 5 seconds (to ensure actual viewing)
        setTimeout(function() {
            // View count is already incremented by ViewServlet
            console.log('Material view tracked');
        }, 5000);
    </script>
</body>
</html>
