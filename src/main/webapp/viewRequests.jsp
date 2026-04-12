<%@ page import="java.sql.*" %>
<%@ page import="com.taran.DBConnection" %>
<%@ page contentType="text/html;charset=UTF-8" %>

<%
String role = (String) session.getAttribute("role");

if (!"admin".equals(role)) {
    response.sendRedirect("dashboard.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
    <title>Event Requests</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">
</head>

<body class="bg-light">

<div class="container mt-5">

    <h2 class="text-center mb-4">📩 Event Requests</h2>

    <table class="table table-bordered table-striped">
        <tr class="table-dark">
            <th>Title</th>
            <th>Description</th>
            <th>Date</th>
            <th>Requested By</th>
            <th>Status</th>
            <th>Action</th>
        </tr>

<%
try {
    Connection con = DBConnection.getConnection();
    Statement st = con.createStatement();

    ResultSet rs = st.executeQuery("SELECT * FROM event_requests");

    while (rs.next()) {
%>
        <tr>
            <td><%= rs.getString("title") %></td>
            <td><%= rs.getString("description") %></td>
            <td><%= rs.getString("date") %></td>
            <td><%= rs.getString("requested_by") %></td>
            <td><%= rs.getString("status") %></td>

            <td>
                <% if ("pending".equals(rs.getString("status"))) { %>
                    <a href="approveRequest?id=<%= rs.getInt("id") %>" 
                       class="btn btn-success btn-sm">Approve</a>

                    <a href="rejectRequest?id=<%= rs.getInt("id") %>" 
                       class="btn btn-danger btn-sm">Reject</a>
                <% } else { %>
                    <span class="text-muted">No Action</span>
                <% } %>
            </td>
        </tr>
<%
    }
} catch (Exception e) {
    e.printStackTrace();
}
%>

    </table>

    <div class="text-center">
        <a href="dashboard.jsp" class="btn btn-primary">Back</a>
    </div>

</div>

</body>
</html>