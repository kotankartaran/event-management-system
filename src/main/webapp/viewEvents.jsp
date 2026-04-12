<%@ page import="java.sql.*" %>
<%@ page import="com.taran.DBConnection" %>
<%@ page contentType="text/html;charset=UTF-8" %>

<%
    String role = (String) session.getAttribute("role");
    String user = (String) session.getAttribute("user");

    if (user == null) {
        response.sendRedirect("login.html");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Events</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        body {
            background: linear-gradient(135deg, #1d2671, #c33764);
            min-height: 100vh;
            color: white;
        }

        .card-custom {
            background: rgba(255,255,255,0.1);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            transition: 0.3s;
            color: white;
        }

        .card-custom:hover {
            transform: translateY(-10px);
            box-shadow: 0 10px 30px rgba(0,0,0,0.4);
        }
    </style>
</head>

<body>

<div class="container mt-5">

    <h2 class="text-center mb-4">🎉 All Events</h2>

    <!-- 🔍 SEARCH + FILTER -->
    <form method="get" class="text-center mb-4">

        <input type="text" name="search" placeholder="Search events..." 
               class="form-control w-25 d-inline">

        <select name="department" class="form-control w-25 d-inline">
            <option value="">All Departments</option>
            <option>CSE</option>
            <option>AIML</option>
            <option>DS</option>
            <option>CYBER</option>
            <option>ECE</option>
            <option>EEE</option>
            <option>MECH</option>
            <option>College Event</option>
        </select>

        <button class="btn btn-light">Filter</button>

    </form>

    <div class="row g-4">

<%
    try {
        Connection con = DBConnection.getConnection();

        String search = request.getParameter("search");
        String dept = request.getParameter("department");

        PreparedStatement ps;

        if ((search != null && !search.isEmpty()) || (dept != null && !dept.isEmpty())) {

            String query = "SELECT * FROM events WHERE 1=1";

            if (search != null && !search.isEmpty()) {
                query += " AND title LIKE ?";
            }

            if (dept != null && !dept.isEmpty()) {
                query += " AND department=?";
            }

            ps = con.prepareStatement(query);

            int index = 1;

            if (search != null && !search.isEmpty()) {
                ps.setString(index++, "%" + search + "%");
            }

            if (dept != null && !dept.isEmpty()) {
                ps.setString(index++, dept);
            }

        } else {
            ps = con.prepareStatement("SELECT * FROM events");
        }

        ResultSet rs = ps.executeQuery();

        boolean hasData = false;

        while (rs.next()) {

            hasData = true;

            int eventId = rs.getInt("id");

            boolean registered = false;

            PreparedStatement ps2 = con.prepareStatement(
                "SELECT * FROM registrations WHERE user_email=? AND event_id=?"
            );

            ps2.setString(1, user);
            ps2.setInt(2, eventId);

            ResultSet rs2 = ps2.executeQuery();

            if (rs2.next()) {
                registered = true;
            }
%>

        <div class="col-md-4">
            <div class="card card-custom p-4">

                <!-- 🖼 IMAGE -->
                <img src="<%= rs.getString("image") %>" 
                     class="img-fluid rounded mb-2"
                     style="height:200px; object-fit:cover;">

                <h4><i class="bi bi-calendar-event"></i> 
                    <%= rs.getString("title") %>
                </h4>

                <p><%= rs.getString("description") %></p>

                <p><i class="bi bi-clock"></i> 
                    <%= rs.getString("date") %>
                </p>

                <p><i class="bi bi-building"></i> 
                    <b><%= rs.getString("department") %></b>
                </p>

                <div class="mt-3">

                <% if ("admin".equals(role)) { %>

                    <a href="deleteEvent?id=<%= eventId %>" 
                       class="btn btn-danger btn-sm">Delete</a>

                <% } else { %>

                    <% if (registered) { %>
                        <button class="btn btn-success btn-sm" disabled>
                            Registered
                        </button>
                    <% } else { %>
                        <a href="payment.jsp?id=<%= eventId %>" 
                           class="btn btn-light btn-sm">
                           Pay & Register
                        </a>
                    <% } %>

                <% } %>

                </div>

            </div>
        </div>

<%
        }

        // ❗ NO RESULTS MESSAGE
        if (!hasData) {
%>
        <div class="text-center">
            <h4>No events found 😢</h4>
        </div>
<%
        }

    } catch (Exception e) {
        e.printStackTrace();
    }
%>

    </div>

    <div class="text-center mt-4">
        <a href="dashboard.jsp" class="btn btn-outline-light">Back</a>
    </div>

</div>

</body>
</html>