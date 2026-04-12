package com.taran;

import java.io.IOException;
import java.sql.*;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/approveRequest")
public class ApproveRequestServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        int id = Integer.parseInt(request.getParameter("id"));

        try {
            Connection con = DBConnection.getConnection();

            // 🔍 GET REQUEST DATA
            PreparedStatement ps1 = con.prepareStatement(
                "SELECT * FROM event_requests WHERE id=?"
            );
            ps1.setInt(1, id);
            ResultSet rs = ps1.executeQuery();

            if (rs.next()) {

                // ✅ INSERT INTO EVENTS (🔥 FIXED)
                PreparedStatement ps2 = con.prepareStatement(
                    "INSERT INTO events(title, description, date, department, image) VALUES (?, ?, ?, ?, ?)"
                );

                ps2.setString(1, rs.getString("title"));
                ps2.setString(2, rs.getString("description"));
                ps2.setString(3, rs.getString("date"));

                // 🔥 IMPORTANT FIX
                ps2.setString(4, rs.getString("department"));
                ps2.setString(5, rs.getString("image"));

                ps2.executeUpdate();

                // ✅ UPDATE STATUS
                PreparedStatement ps3 = con.prepareStatement(
                    "UPDATE event_requests SET status='approved' WHERE id=?"
                );
                ps3.setInt(1, id);
                ps3.executeUpdate();
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect("viewRequests.jsp");
    }
}