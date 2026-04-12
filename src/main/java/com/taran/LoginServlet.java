package com.taran;

import java.io.IOException;
import java.sql.*;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        try {
            Connection con = DBConnection.getConnection();

            String query = "SELECT * FROM users WHERE email=? AND password=?";
            PreparedStatement ps = con.prepareStatement(query);

            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                // ✅ LOGIN SUCCESS
                HttpSession session = request.getSession();

                session.setAttribute("user", email);
                session.setAttribute("role", rs.getString("role"));

                // 🔥 IMPORTANT FIX
                response.sendRedirect(request.getContextPath() + "/dashboard.jsp");

            } else {
                // ❌ LOGIN FAILED
                response.sendRedirect(request.getContextPath() + "/login.html?error=invalid");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}