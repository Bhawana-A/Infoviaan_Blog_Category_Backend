package com.infoviaan.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import com.infoviaan.dao.BlogDao;
import com.infoviaan.model.Blog;

@WebServlet("/updateBlog")
public class UpdateBlogServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int blogId = Integer.parseInt(request.getParameter("blogId"));
        String title = request.getParameter("title");
        String summary = request.getParameter("summary");
        String content = request.getParameter("content");
        String difficulty = request.getParameter("difficultyLevel");
        int readTime = Integer.parseInt(request.getParameter("readTime"));
        String thumbUrl = request.getParameter("thumbnailUrl");

        Blog blog = new Blog();
        blog.setBlogId(blogId);
        blog.setTitle(title);
        blog.setSummary(summary);
        blog.setContent(content);
        blog.setDifficultyLevel(difficulty);
        blog.setReadTime(readTime);
        blog.setThumbnailUrl(thumbUrl);

        BlogDao dao = new BlogDao();
        if (dao.updateBlog(blog)) {
            response.sendRedirect("addBlog.jsp?msg=Blog updated successfully");
        } else {
            response.sendRedirect("edit-blog.jsp?error=Failed to update blog");
        }
    }
}
