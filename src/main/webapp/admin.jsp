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

<%
if (session.getAttribute("user") == null) {
    response.sendRedirect("login.html");
    return;
}
%>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Panel</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">
</head>

<body class="bg-light">

<div class="container mt-5">

    <h2 class="text-center mb-4">All Registrations</h2>

    <table class="table table-bordered">
        <tr class="table-dark">
            <th>User Email</th>
            <th>Event Title</th>
            <th>Date</th>
        </tr>

<%
try {
    Connection con = DBConnection.getConnection();

    String query = "SELECT r.user_email, e.title, e.date FROM registrations r JOIN events e ON r.event_id = e.id";

    Statement st = con.createStatement();
    ResultSet rs = st.executeQuery(query);

    while (rs.next()) {
%>
        <tr>
            <td><%= rs.getString("user_email") %></td>
            <td><%= rs.getString("title") %></td>
            <td><%= rs.getString("date") %></td>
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