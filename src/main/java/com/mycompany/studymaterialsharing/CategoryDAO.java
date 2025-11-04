package com.mycompany.studymaterialsharing;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class CategoryDAO {
    public static List<String[]> getAllCategories() {
        List<String[]> list = new ArrayList<>();
        String sql = "SELECT category_id, category_name FROM categories";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                list.add(new String[]{String.valueOf(rs.getInt("category_id")), rs.getString("category_name")});
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }
}
