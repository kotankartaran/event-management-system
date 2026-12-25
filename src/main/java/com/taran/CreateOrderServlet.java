package com.taran;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import com.razorpay.Order;
import com.razorpay.RazorpayClient;

import org.json.JSONObject;

@WebServlet("/createOrder")
public class CreateOrderServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {

            RazorpayClient client = new RazorpayClient(
                System.getenv("RAZORPAY_KEY_ID"),
                System.getenv("RAZORPAY_KEY_SECRET"));

            JSONObject options = new JSONObject();
            options.put("amount", 10000); // ₹100
            options.put("currency", "INR");
            options.put("receipt", "txn_123456");

            Order order = client.orders.create(options);

            response.setContentType("application/json");
            response.getWriter().print(order.toString());

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
