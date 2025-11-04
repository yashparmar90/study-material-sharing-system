package com.mycompany.studymaterialsharing;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.*;

@WebServlet("/DownloadServlet")
public class DownloadServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int mid = Integer.parseInt(request.getParameter("mid"));
        StudyMaterial m = MaterialDAO.getMaterialById(mid);
        if (m == null) {
            response.getWriter().write("Material not found");
            return;
        }
        
        File downloadFile = new File(m.getFilePath());
        FileInputStream inStream = new FileInputStream(downloadFile);
        
        response.setContentType(getServletContext().getMimeType(m.getFileName()));
        response.setContentLength((int) downloadFile.length());
        response.setHeader("Content-Disposition", "attachment; filename=\"" + m.getFileName() + "\"");
        
        OutputStream outStream = response.getOutputStream();
        byte[] buffer = new byte[4096];
        int bytesRead;
        while ((bytesRead = inStream.read(buffer)) != -1) {
            outStream.write(buffer, 0, bytesRead);
        }
        
        inStream.close();
        outStream.close();
        
        MaterialDAO.incrementDownloadCount(mid);
    }
}
