package com.infoviaan.servlet;

import java.io.IOException;

import com.infoviaan.dao.CategoryDao;
import com.infoviaan.model.Category;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/updateCategoryServlet")
public class UpdateCategoryServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        // GET FORM DATA
        int categoryId =
                Integer.parseInt(
                        request.getParameter("categoryId"));

        String name =
                request.getParameter("name");

        String description =
                request.getParameter("description");

        String iconClass =
                request.getParameter("iconClass");

        // SET DATA IN MODEL
        Category category = new Category();

        category.setCategoryId(categoryId);

        category.setName(name);

        category.setDescription(description);

        category.setIconClass(iconClass);

        // DAO CALL
        CategoryDao dao = new CategoryDao();

        boolean status =
                dao.updateCategory(category);

        // REDIRECT
        if(status) {

            response.sendRedirect("categorySettings.jsp?msg=Category updated successfully");

        } else {

            response.getWriter()
                    .println("Category Update Failed");
        }
    }
}