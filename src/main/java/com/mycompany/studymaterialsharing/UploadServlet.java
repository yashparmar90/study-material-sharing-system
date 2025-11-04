package com.mycompany.studymaterialsharing;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.File;
import java.io.IOException;

@WebServlet("/UploadServlet")
@MultipartConfig(fileSizeThreshold = 1024*1024*1,
                 maxFileSize = 1024*1024*50,
                 maxRequestSize = 1024*1024*60)
public class UploadServlet extends HttpServlet {
    private static final String UPLOAD_DIR = "D:/StudyMaterialUploads";
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        Integer userId = (Integer) session.getAttribute("userId");
        String userType = (String) session.getAttribute("userType");
        
        if (userId == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        String title = request.getParameter("title");
        String description = request.getParameter("description");
        int categoryId = Integer.parseInt(request.getParameter("categoryId"));
        
        Part filePart = request.getPart("file");
        String fileName = FileUtil.getFileName(filePart);
        
        if (MaterialDAO.isDuplicateFile(fileName)) {
            request.setAttribute("error", "A file with this name already exists. Please rename your file or choose a different file.");
            request.getRequestDispatcher("upload.jsp").forward(request, response);
            return;
        }
        
        File uploadDir = new File(UPLOAD_DIR);
        if (!uploadDir.exists()) uploadDir.mkdirs();
        
        String filePath = UPLOAD_DIR + File.separator + fileName;
        File physicalFile = new File(filePath);
        if (physicalFile.exists()) {
            request.setAttribute("error", "A file with this name already exists on the server. Please rename your file.");
            request.getRequestDispatcher("upload.jsp").forward(request, response);
            return;
        }
        
        filePart.write(filePath);
        
        StudyMaterial m = new StudyMaterial();
        m.setTitle(title);
        m.setDescription(description);
        m.setFileName(fileName);
        m.setFilePath(filePath);
        m.setCategoryId(categoryId);
        m.setUploadedBy(userId);
        m.setApprovalStatus("admin".equals(userType) ? "approved" : "pending");
        
        boolean saved = MaterialDAO.saveMaterial(m);
        if (saved) {
            if ("admin".equals(userType)) {
                response.sendRedirect("dashboard.jsp?success=uploaded");
            } else {
                response.sendRedirect("dashboard.jsp?success=pending");
            }
        } else {
            response.getWriter().write("Error saving material.");
        }
    }
}
