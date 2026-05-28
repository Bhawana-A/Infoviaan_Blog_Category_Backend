package com.infoviaan.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.infoviaan.model.Category;
import com.infoviaan.util.DBConnection;

public class CategoryDao {

    // 1. GET ALL CATEGORIES
    public List<Category> getAllCategories() {

        List<Category> list = new ArrayList<>();

        String sql = "SELECT * FROM Category";

        try (
                Connection conn = DBConnection.getConnection();

                PreparedStatement ps =
                        conn.prepareStatement(sql);

                ResultSet rs = ps.executeQuery()
        ) {

            while (rs.next()) {

                Category c = new Category();

                c.setCategoryId(
                        rs.getInt("category_id"));

                c.setName(
                        rs.getString("name"));

                c.setDescription(
                        rs.getString("description"));

                c.setIconClass(
                        rs.getString("icon_class"));

                list.add(c);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    // 2. ADD CATEGORY
    public boolean addCategory(Category category) {

        String sql =
        "INSERT INTO Category(name,description,icon_class) VALUES(?,?,?)";

        try (
                Connection conn = DBConnection.getConnection();

                PreparedStatement ps =
                        conn.prepareStatement(sql)
        ) {

            ps.setString(1, category.getName());

            ps.setString(2, category.getDescription());

            ps.setString(3, category.getIconClass());

            return ps.executeUpdate() > 0;

        } catch (Exception e) {

            e.printStackTrace();

            return false;
        }
    }

    // 3. GET CATEGORY BY ID
    public Category getCategoryById(int id) {

        Category category = null;

        String sql =
        "SELECT * FROM category WHERE category_id=?";

        try (
                Connection conn = DBConnection.getConnection();

                PreparedStatement ps =
                        conn.prepareStatement(sql)
        ) {

            ps.setInt(1, id);

            ResultSet rs = ps.executeQuery();

            if(rs.next()) {

                category = new Category();

                category.setCategoryId(
                        rs.getInt("category_id"));

                category.setName(
                        rs.getString("name"));

                category.setDescription(
                        rs.getString("description"));

                category.setIconClass(
                        rs.getString("icon_class"));
            }

        } catch (Exception e) {

            e.printStackTrace();
        }

        return category;
    }

    // 4. UPDATE CATEGORY
    public boolean updateCategory(Category category) {

        String sql =
        "UPDATE category SET name=?, description=?, icon_class=? WHERE category_id=?";

        try (
                Connection conn = DBConnection.getConnection();

                PreparedStatement ps =
                        conn.prepareStatement(sql)
        ) {

            ps.setString(1, category.getName());

            ps.setString(2, category.getDescription());

            ps.setString(3, category.getIconClass());

            ps.setInt(4, category.getCategoryId());

            return ps.executeUpdate() > 0;

        } catch (Exception e) {

            e.printStackTrace();

            return false;
        }
    }

    // 5. DELETE CATEGORY
    public boolean deleteCategory(int id) {

        String sql =
        "DELETE FROM category WHERE category_id=?";

        try (
                Connection conn = DBConnection.getConnection();

                PreparedStatement ps =
                        conn.prepareStatement(sql)
        ) {

            ps.setInt(1, id);

            return ps.executeUpdate() > 0;

        } catch (Exception e) {

            e.printStackTrace();

            return false;
        }
    }
}