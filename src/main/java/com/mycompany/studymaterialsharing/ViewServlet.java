package com.mycompany.studymaterialsharing;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.*;

@WebServlet("/ViewServlet")
public class ViewServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int mid = Integer.parseInt(request.getParameter("mid"));
        StudyMaterial m = MaterialDAO.getMaterialById(mid);
        
        if (m == null) {
            response.getWriter().write("Material not found");
            return;
        }
        
        File file = new File(m.getFilePath());
        
        if (!file.exists()) {
            response.getWriter().write("File not found on server");
            return;
        }
        
        String fileName = m.getFileName().toLowerCase();
        String contentType = "application/octet-stream";
        
        if (fileName.endsWith(".pdf")) {
            contentType = "application/pdf";
        } else if (fileName.endsWith(".doc")) {
            contentType = "application/msword";
        } else if (fileName.endsWith(".docx")) {
            contentType = "application/vnd.openxmlformats-officedocument.wordprocessingml.document";
        } else if (fileName.endsWith(".ppt")) {
            contentType = "application/vnd.ms-powerpoint";
        } else if (fileName.endsWith(".pptx")) {
            contentType = "application/vnd.openxmlformats-officedocument.presentationml.presentation";
        } else if (fileName.endsWith(".txt")) {
            contentType = "text/plain";
        }
        
        response.setContentType(contentType);
        response.setContentLength((int) file.length());
        
        response.setHeader("Content-Disposition", "inline; filename=\"" + m.getFileName() + "\"");
        
        response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate, private");
        response.setHeader("Pragma", "no-cache");
        response.setDateHeader("Expires", 0);
        response.setHeader("X-Content-Type-Options", "nosniff");
        response.setHeader("X-Frame-Options", "SAMEORIGIN");
        
        response.setHeader("Content-Security-Policy", "default-src 'self'");
        
        try (FileInputStream inStream = new FileInputStream(file);
             OutputStream outStream = response.getOutputStream()) {
            
            byte[] buffer = new byte[4096];
            int bytesRead;
            while ((bytesRead = inStream.read(buffer)) != -1) {
                outStream.write(buffer, 0, bytesRead);
            }
        }
        
        MaterialDAO.incrementDownloadCount(mid);
    }
}
