package com.infoviaan.dao;

import com.infoviaan.model.Blog;
import com.infoviaan.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class BlogDao {

    // 1. ADD BLOG
    public boolean addBlog(Blog blog) {
        String sql = "INSERT INTO Blog (title, summary, content, difficulty_level, read_time, thumbnail_url, categoryId) VALUES (?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, blog.getTitle());
            ps.setString(2, blog.getSummary());
            ps.setString(3, blog.getContent());
            ps.setString(4, blog.getDifficultyLevel());
            ps.setInt(5, blog.getReadTime());
            ps.setString(6, blog.getThumbnailUrl());
            ps.setInt(7, blog.getCategoryId());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { 
            e.printStackTrace(); 
            return false; 
        }
    }

    // 2. GET ALL BLOGS
    public List<Blog> getAllBlogs() {
        List<Blog> list = new ArrayList<>();
        String sql = "SELECT * FROM Blog ORDER BY created_at DESC";
        try (Connection conn = DBConnection.getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) {
                Blog b = new Blog();
                b.setBlogId(rs.getInt("blog_id"));
                b.setTitle(rs.getString("title"));
                b.setSummary(rs.getString("summary"));
                b.setContent(rs.getString("content"));
                b.setDifficultyLevel(rs.getString("difficulty_level"));
                b.setReadTime(rs.getInt("read_time"));
                b.setThumbnailUrl(rs.getString("thumbnail_url"));
                b.setCategoryId(rs.getInt("categoryId"));
                b.setCreatedAt(rs.getTimestamp("created_at"));
                b.setUpdatedAt(rs.getTimestamp("updated_at"));
                list.add(b);
            }
        } catch (SQLException e) { 
            e.printStackTrace(); 
        }
        return list;
    }

    // 3. UPDATE BLOG
    public boolean updateBlog(Blog blog) {
        String sql = "UPDATE Blog SET title=?, summary=?, content=?, difficulty_level=?, read_time=?, thumbnail_url=?, categoryId=? WHERE blog_id=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, blog.getTitle());
            ps.setString(2, blog.getSummary());
            ps.setString(3, blog.getContent());
            ps.setString(4, blog.getDifficultyLevel());
            ps.setInt(5, blog.getReadTime());
            ps.setString(6, blog.getThumbnailUrl());
            ps.setInt(7, blog.getCategoryId());
            ps.setInt(8, blog.getBlogId());
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // 4. DELETE BLOG
    public boolean deleteBlog(int id) {
        String sql = "DELETE FROM Blog WHERE blog_id=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // 5. GET SINGLE BLOG BY ID
    public Blog getBlogById(int id) {
        Blog blog = null;
        String sql = "SELECT * FROM Blog WHERE blog_id=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                blog = new Blog();
                blog.setBlogId(rs.getInt("blog_id"));
                blog.setTitle(rs.getString("title"));
                blog.setSummary(rs.getString("summary"));
                blog.setContent(rs.getString("content"));
                blog.setDifficultyLevel(rs.getString("difficulty_level"));
                blog.setReadTime(rs.getInt("read_time"));
                blog.setThumbnailUrl(rs.getString("thumbnail_url"));
                blog.setCategoryId(rs.getInt("categoryId"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return blog;
    }
    
    
    	//Blog by category    
    public List<Blog> getBlogsByCategory(int categoryId) {

        List<Blog> list = new ArrayList<>();

        String sql =
            "SELECT * FROM Blog WHERE categoryId=?";

        try (
            Connection conn = DBConnection.getConnection();

            PreparedStatement ps =
                conn.prepareStatement(sql);
        ){

            ps.setInt(1, categoryId);

            ResultSet rs = ps.executeQuery();

            while(rs.next()){

                Blog b = new Blog();

                b.setBlogId(rs.getInt("blog_id"));

                b.setTitle(rs.getString("title"));

                b.setSummary(rs.getString("summary"));

                b.setContent(rs.getString("content"));

                b.setDifficultyLevel(
                    rs.getString("difficulty_level")
                );

                b.setReadTime(
                    rs.getInt("read_time")
                );

                b.setThumbnailUrl(
                    rs.getString("thumbnail_url")
                );

                b.setCategoryId(
                    rs.getInt("categoryId")
                );

                list.add(b);
            }

        } catch(Exception e){

            e.printStackTrace();
        }

        return list;
    }
    
    
 // difficulty level
    public List<Blog> getBlogsByDifficulty(String difficulty) {

        List<Blog> blogs = new ArrayList<>();

        try {

            Connection con = DBConnection.getConnection();

            String query = "SELECT * FROM Blog WHERE difficulty_level = ?";

            PreparedStatement ps = con.prepareStatement(query);

            ps.setString(1, difficulty);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Blog blog = new Blog();

                blog.setBlogId(rs.getInt("blog_id"));
                blog.setTitle(rs.getString("title"));
                blog.setSummary(rs.getString("summary"));
                blog.setContent(rs.getString("content"));
                blog.setThumbnailUrl(rs.getString("thumbnail_url"));
                blog.setDifficultyLevel(rs.getString("difficulty_level"));
                blog.setReadTime(rs.getInt("read_time"));
                blog.setCategoryId(rs.getInt("categoryId"));

                blogs.add(blog);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return blogs;
    }
    
    
 // category + difficulty
    public List<Blog> getBlogsByCategoryAndDifficulty(int categoryId, String difficulty) {

        List<Blog> blogs = new ArrayList<>();

        try {

            Connection con = DBConnection.getConnection();

            String query = "SELECT * FROM Blog WHERE categoryId=? AND difficulty_level=?";

            PreparedStatement ps = con.prepareStatement(query);

            ps.setInt(1, categoryId);
            ps.setString(2, difficulty);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Blog blog = new Blog();

                blog.setBlogId(rs.getInt("blog_id"));
                blog.setTitle(rs.getString("title"));
                blog.setSummary(rs.getString("summary"));
                blog.setContent(rs.getString("content"));
                blog.setThumbnailUrl(rs.getString("thumbnail_url"));
                blog.setDifficultyLevel(rs.getString("difficulty_level"));
                blog.setReadTime(rs.getInt("read_time"));
                blog.setCategoryId(rs.getInt("categoryId"));

                blogs.add(blog);
            }

        } catch (Exception e) {

            e.printStackTrace();
        }

        return blogs;
    }
    
}