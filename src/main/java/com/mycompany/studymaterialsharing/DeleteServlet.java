package com.mycompany.studymaterialsharing;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.File;
import java.io.IOException;

@WebServlet("/DeleteServlet")
public class DeleteServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        String userType = (String) session.getAttribute("userType");
        
        if (!"admin".equals(userType)) {
            response.sendRedirect("dashboard.jsp?error=unauthorized");
            return;
        }
        
        int materialId = Integer.parseInt(request.getParameter("mid"));
        
        StudyMaterial material = MaterialDAO.getMaterialById(materialId);
        
        if (material != null) {
            boolean deleted = MaterialDAO.deleteMaterial(materialId);
            
            if (deleted) {
                File file = new File(material.getFilePath());
                if (file.exists()) {
                    file.delete();
                }
                response.sendRedirect("materials.jsp?success=deleted");
            } else {
                response.sendRedirect("materials.jsp?error=deletefailed");
            }
        } else {
            response.sendRedirect("materials.jsp?error=notfound");
        }
    }
}
