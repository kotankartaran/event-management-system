package com.taran;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/addEvent")
public class AddEventServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 🔐 CHECK ADMIN
        HttpSession session = request.getSession();
        String role = (String) session.getAttribute("role");

        if (!"admin".equals(role)) {
            response.sendRedirect("dashboard.jsp");
            return;
        }

        // 📥 GET DATA
        String title = request.getParameter("title");
        String description = request.getParameter("description");
        String date = request.getParameter("date");
        String department = request.getParameter("department");   // ✅ NEW
        String image = request.getParameter("image");             // ✅ NEW

        try {
            Connection con = DBConnection.getConnection();

            // ✅ UPDATED QUERY
            String query = "INSERT INTO events (title, description, date, department, image) VALUES (?, ?, ?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(query);

            ps.setString(1, title);
            ps.setString(2, description);
            ps.setString(3, date);
            ps.setString(4, department);
            ps.setString(5, image);

            ps.executeUpdate();

            // ✅ SUCCESS
            response.sendRedirect("viewEvents.jsp");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}