package com.mycompany.studymaterialsharing;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class MaterialDAO {
    public static List<StudyMaterial> getRecentMaterials(int limit) {
        List<StudyMaterial> list = new ArrayList<>();
        String sql = "SELECT m.material_id, m.title, c.category_name, u.full_name, m.upload_date "
                   + "FROM study_materials m "
                   + "JOIN categories c ON m.category_id = c.category_id "
                   + "JOIN users u ON m.uploaded_by = u.user_id "
                   + "WHERE m.approval_status = 'approved' "
                   + "ORDER BY m.upload_date DESC LIMIT ?";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, limit);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                StudyMaterial m = new StudyMaterial();
                m.setMaterialId(rs.getInt("material_id"));
                m.setTitle(rs.getString("title"));
                m.setCategoryName(rs.getString("category_name"));
                m.setUploaderName(rs.getString("full_name"));
                m.setUploadDate(rs.getTimestamp("upload_date"));
                list.add(m);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }
    
    public static List<StudyMaterial> getAllMaterials() {
        List<StudyMaterial> list = new ArrayList<>();
        String sql = "SELECT m.material_id, m.title, c.category_name, u.full_name, m.upload_date, m.download_count "
                   + "FROM study_materials m "
                   + "JOIN categories c ON m.category_id = c.category_id "
                   + "JOIN users u ON m.uploaded_by = u.user_id "
                   + "WHERE m.approval_status = 'approved' "
                   + "ORDER BY m.title";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                StudyMaterial m = new StudyMaterial();
                m.setMaterialId(rs.getInt("material_id"));
                m.setTitle(rs.getString("title"));
                m.setCategoryName(rs.getString("category_name"));
                m.setUploaderName(rs.getString("full_name"));
                m.setUploadDate(rs.getTimestamp("upload_date"));
                m.setDownloadCount(rs.getInt("download_count"));
                list.add(m);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }
    
    public static boolean saveMaterial(StudyMaterial m) {
        String sql = "INSERT INTO study_materials (title, description, file_name, file_path, category_id, uploaded_by, approval_status) "
                   + "VALUES (?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, m.getTitle());
            ps.setString(2, m.getDescription());
            ps.setString(3, m.getFileName());
            ps.setString(4, m.getFilePath());
            ps.setInt(5, m.getCategoryId());
            ps.setInt(6, m.getUploadedBy());
            ps.setString(7, m.getApprovalStatus());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    public static StudyMaterial getMaterialById(int id) {
        String sql = "SELECT * FROM study_materials WHERE material_id = ?";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                StudyMaterial m = new StudyMaterial();
                m.setMaterialId(id);
                m.setTitle(rs.getString("title"));
                m.setDescription(rs.getString("description"));
                m.setFileName(rs.getString("file_name"));
                m.setFilePath(rs.getString("file_path"));
                m.setDownloadCount(rs.getInt("download_count"));
                return m;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
    
    public static void incrementDownloadCount(int id) {
        String sql = "UPDATE study_materials SET download_count = download_count + 1 WHERE material_id = ?";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
    
    public static boolean deleteMaterial(int id) {
        String sql = "DELETE FROM study_materials WHERE material_id = ?";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    public static List<StudyMaterial> getPendingMaterials() {
        List<StudyMaterial> list = new ArrayList<>();
        String sql = "SELECT m.material_id, m.title, m.description, c.category_name, u.full_name, m.upload_date, m.file_name "
                   + "FROM study_materials m "
                   + "JOIN categories c ON m.category_id = c.category_id "
                   + "JOIN users u ON m.uploaded_by = u.user_id "
                   + "WHERE m.approval_status = 'pending' "
                   + "ORDER BY m.upload_date DESC";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                StudyMaterial m = new StudyMaterial();
                m.setMaterialId(rs.getInt("material_id"));
                m.setTitle(rs.getString("title"));
                m.setDescription(rs.getString("description"));
                m.setCategoryName(rs.getString("category_name"));
                m.setUploaderName(rs.getString("full_name"));
                m.setUploadDate(rs.getTimestamp("upload_date"));
                m.setFileName(rs.getString("file_name"));
                list.add(m);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }
    
    public static boolean updateApprovalStatus(int materialId, String status) {
        String sql = "UPDATE study_materials SET approval_status = ? WHERE material_id = ?";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setInt(2, materialId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    public static List<StudyMaterial> getMaterialsByCategory(String categoryName) {
        List<StudyMaterial> list = new ArrayList<>();
        String sql = "SELECT m.material_id, m.title, m.description, c.category_name, u.full_name, m.upload_date, m.download_count "
                   + "FROM study_materials m "
                   + "JOIN categories c ON m.category_id = c.category_id "
                   + "JOIN users u ON m.uploaded_by = u.user_id "
                   + "WHERE m.approval_status = 'approved' AND c.category_name = ? "
                   + "ORDER BY m.upload_date DESC";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, categoryName);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                StudyMaterial m = new StudyMaterial();
                m.setMaterialId(rs.getInt("material_id"));
                m.setTitle(rs.getString("title"));
                m.setDescription(rs.getString("description"));
                m.setCategoryName(rs.getString("category_name"));
                m.setUploaderName(rs.getString("full_name"));
                m.setUploadDate(rs.getTimestamp("upload_date"));
                m.setDownloadCount(rs.getInt("download_count"));
                list.add(m);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }
    
    public static boolean isDuplicateFile(String fileName) {
        String sql = "SELECT COUNT(*) FROM study_materials WHERE LOWER(file_name) = LOWER(?)";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, fileName);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getInt(1) > 0;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    public static boolean isDuplicateTitle(String title) {
        String sql = "SELECT COUNT(*) FROM study_materials WHERE LOWER(title) = LOWER(?)";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, title);
            ResultSet rs = ps.executeQuery();
            if (rs.next() && rs.getInt(1) > 0) {
                return true;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        String normalizedTitle = title.replaceAll("[^a-zA-Z\\s]", "").trim().toLowerCase();
        String sql2 = "SELECT title FROM study_materials";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql2);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                String existingTitle = rs.getString("title");
                String normalizedExisting = existingTitle.replaceAll("[^a-zA-Z\\s]", "").trim().toLowerCase();
                if (normalizedTitle.equals(normalizedExisting)) {
                    return true;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return false;
    }
}
