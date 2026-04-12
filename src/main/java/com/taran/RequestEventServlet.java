package com.taran;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/requestEvent")
public class RequestEventServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 🔐 Get session
        HttpSession session = request.getSession();
        String user = (String) session.getAttribute("user");

        // 🚨 If not logged in
        if (user == null) {
            response.sendRedirect("login.html");
            return;
        }

        // 📥 Get form data
        String title = request.getParameter("title");
        String description = request.getParameter("description");
        String date = request.getParameter("date");
        String department = request.getParameter("department"); // ✅ NEW
        String image = request.getParameter("image");           // ✅ NEW

        try {
            Connection con = DBConnection.getConnection();

            String query = "INSERT INTO event_requests(title, description, date, requested_by, department, image, status) VALUES (?, ?, ?, ?, ?, ?, 'pending')";
            PreparedStatement ps = con.prepareStatement(query);

            ps.setString(1, title);
            ps.setString(2, description);
            ps.setString(3, date);
            ps.setString(4, user);
            ps.setString(5, department);
            ps.setString(6, image);

            ps.executeUpdate();

            // ✅ ALWAYS REDIRECT
            response.sendRedirect("dashboard.jsp?success=request");

        } catch (Exception e) {
            e.printStackTrace();

            // 🔥 SHOW ERROR (instead of blank screen)
            response.getWriter().println("Error: " + e.getMessage());
        }
    }
}