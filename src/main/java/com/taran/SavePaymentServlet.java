package com.taran;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/savePayment")
public class SavePaymentServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        HttpSession session = request.getSession();
        String user = (String) session.getAttribute("user");

        int eventId = Integer.parseInt(request.getParameter("event_id"));
        String paymentId = request.getParameter("payment_id");

        try {
            Connection con = DBConnection.getConnection();

            // 💳 Save payment
            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO payments(user_email, event_id, payment_id, amount, status) VALUES (?, ?, ?, ?, ?)"
            );

            ps.setString(1, user);
            ps.setInt(2, eventId);
            ps.setString(3, paymentId);
            ps.setInt(4, 100);
            ps.setString(5, "SUCCESS");

            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }

        // ✅ THEN REGISTER EVENT
        response.sendRedirect("registerEvent?id=" + eventId);
    }
}