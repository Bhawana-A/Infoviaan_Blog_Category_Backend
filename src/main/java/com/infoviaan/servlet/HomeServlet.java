package com.infoviaan.servlet;

import java.io.IOException;
import java.util.List;

import com.infoviaan.dao.BlogDao;
import com.infoviaan.dao.CategoryDao;
import com.infoviaan.model.Blog;
import com.infoviaan.model.Category;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/home")
public class HomeServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        // BLOG DAO
        BlogDao blogDao = new BlogDao();

        // CATEGORY DAO
        CategoryDao categoryDao = new CategoryDao();

        // GET ALL BLOGS
        List<Blog> blogs = blogDao.getAllBlogs();

        // GET ALL CATEGORIES
        List<Category> categories =
                categoryDao.getAllCategories();

        // SEND BLOGS TO JSP
        request.setAttribute("blogs", blogs);

        // SEND CATEGORIES TO JSP
        request.setAttribute("categories", categories);

        // FORWARD TO JSP
        request.getRequestDispatcher("index.jsp")
               .forward(request, response);
    }
}