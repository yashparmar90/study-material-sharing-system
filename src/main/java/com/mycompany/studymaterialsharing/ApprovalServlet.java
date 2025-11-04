package com.mycompany.studymaterialsharing;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/ApprovalServlet")
public class ApprovalServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        String userType = (String) session.getAttribute("userType");
        
        if (!"admin".equals(userType)) {
            response.sendRedirect("dashboard.jsp?error=unauthorized");
            return;
        }
        
        int materialId = Integer.parseInt(request.getParameter("materialId"));
        String action = request.getParameter("action");
        
        String status = "approve".equals(action) ? "approved" : "rejected";
        boolean updated = MaterialDAO.updateApprovalStatus(materialId, status);
        
        if (updated) {
            response.sendRedirect("pending-materials.jsp?success=" + action + "d");
        } else {
            response.sendRedirect("pending-materials.jsp?error=failed");
        }
    }
}
