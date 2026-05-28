package com.infoviaan.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import com.infoviaan.dao.CategoryDao;
import com.infoviaan.model.Category;

@WebServlet("/admin/addCategory")
public class AddCategoryServlet extends HttpServlet {
    
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String name = request.getParameter("categoryName");
        String description = request.getParameter("categoryDesc");
        String iconClass = request.getParameter("categoryIcon");

        if (name == null || name.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/addBlog.jsp?error=Category name is required");
            return;
        }

        Category cat = new Category();
        cat.setName(name);
        cat.setDescription(description);
        cat.setIconClass(iconClass);

        CategoryDao dao = new CategoryDao();
        if (dao.addCategory(cat)) {
            response.sendRedirect(request.getContextPath() + "/addBlog.jsp?msg=Category added successfully");
        } else {
            response.sendRedirect(request.getContextPath() + "/addBlog.jsp?error=Failed to add category");
        }
    }
}