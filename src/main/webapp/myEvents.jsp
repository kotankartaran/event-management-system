<%@ page import="java.sql.*" %>
<%@ page import="com.taran.DBConnection" %>
<%@ page contentType="text/html;charset=UTF-8" %>

<%
    String user = (String) session.getAttribute("user");

    if (user == null) {
        response.sendRedirect("login.html");
        return;
    }
%>

<%
if (session.getAttribute("user") == null) {
    response.sendRedirect("login.html");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
    <title>My Events</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">
</head>

<body class="bg-light">

<div class="container mt-5">

    <h2 class="text-center mb-4">My Registered Events</h2>

    <table class="table table-bordered table-striped">
        <tr class="table-dark">
            <th>Title</th>
            <th>Description</th>
            <th>Date</th>
            <th>Action</th>
        </tr>

<%
    try {
        Connection con = DBConnection.getConnection();

        String query = "SELECT e.* FROM events e JOIN registrations r ON e.id = r.event_id WHERE r.user_email=?";
        PreparedStatement ps = con.prepareStatement(query);

        ps.setString(1, user);

        ResultSet rs = ps.executeQuery();

        while (rs.next()) {
%>
        <tr>
            <td><%= rs.getString("title") %></td>
            <td><%= rs.getString("description") %></td>
            <td><%= rs.getString("date") %></td>

            <td>
                <a href="cancelEvent?id=<%= rs.getInt("id") %>" 
                   class="btn btn-danger btn-sm">
                   Cancel
                </a>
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