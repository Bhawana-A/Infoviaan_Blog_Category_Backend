package com.infoviaan.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import com.infoviaan.dao.BlogDao;
import com.infoviaan.model.Blog;

@WebServlet("/addBlog")
public class AddBlogServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Form Data Fetching
        String title = request.getParameter("title");
        String summary = request.getParameter("summary");
        String content = request.getParameter("content");
        String difficulty = request.getParameter("difficultyLevel");
        String readTimeStr = request.getParameter("readTime");
        String categoryIdStr = request.getParameter("categoryId");
        String thumbUrl = request.getParameter("thumbnailUrl");

        // Validation Check
        if (title == null || title.trim().isEmpty()
                || content == null || content.trim().isEmpty()
                || readTimeStr == null || readTimeStr.trim().isEmpty()
                || categoryIdStr == null || categoryIdStr.trim().isEmpty()) {

            response.sendRedirect(request.getContextPath() + "/addBlog.jsp?error=Please fill all required fields");
            return;
        }

        int readTime;
        int categoryId;

        try {
            readTime = Integer.parseInt(readTimeStr);
            categoryId = Integer.parseInt(categoryIdStr);
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/addBlog.jsp?error=Invalid read time or category");
            return;
        }

        // Setting data into Blog Object
        Blog blog = new Blog();
        blog.setTitle(title);
        blog.setSummary(summary);
        blog.setContent(content);
        blog.setDifficultyLevel(difficulty);
        blog.setReadTime(readTime);
        blog.setThumbnailUrl(thumbUrl);
        blog.setCategoryId(categoryId); // Fixed: It was missing earlier

        BlogDao dao = new BlogDao();

        if (dao.addBlog(blog)) {
            response.sendRedirect(request.getContextPath() + "/addBlog.jsp?msg=Blog added successfully");
        } else {
            response.sendRedirect(request.getContextPath() + "/addBlog.jsp?error=Failed to add blog");
        }
    }
}