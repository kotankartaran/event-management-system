<%@ page contentType="text/html;charset=UTF-8" %>

<%
String user = (String) session.getAttribute("user");
String role = (String) session.getAttribute("role");

if (user == null) {
    response.sendRedirect("login.html");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
    <title>Dashboard</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">
    <style>
    .glass {
        background: rgba(255, 255, 255, 0.15);
        backdrop-filter: blur(10px);
        border-radius: 20px;
        color: white;
        transition: 0.3s;
    }

    .glass:hover {
        transform: translateY(-10px);
        box-shadow: 0px 10px 30px rgba(0,0,0,0.3);
    }
    </style>
    
</head>

<body class="bg-light">
<body style="background: linear-gradient(135deg, #1d2671, #c33764); min-height:100vh;">

<nav class="navbar navbar-dark bg-dark px-4 shadow">
    <span class="navbar-brand fw-bold">🚀 GCET Events</span>
    <a href="logout" class="btn btn-danger">Logout</a>
</nav>

<div class="container mt-5 text-center text-white">

    <h2 class="mb-3 fw-bold">Welcome 👋</h2>
    <p class="text-light">Logged in as <b><%= user %></b></p>

    <div class="row mt-4 g-4">

        <!-- CARD TEMPLATE -->
        <div class="col-md-3">
            <div class="card glass p-4 text-center">
                <i class="bi bi-calendar-event fs-1"></i>
                <h5 class="mt-2">View Events</h5>
                <a href="viewEvents.jsp" class="btn btn-light mt-2">Open</a>
            </div>
        </div>

        <div class="col-md-3">
            <div class="card glass p-4 text-center">
                <i class="bi bi-ticket-perforated fs-1"></i>
                <h5 class="mt-2">My Events</h5>
                <a href="myEvents.jsp" class="btn btn-warning mt-2">Open</a>
            </div>
        </div>

        <div class="col-md-3">
            <div class="card glass p-4 text-center">
                <i class="bi bi-send fs-1"></i>
                <h5 class="mt-2">Request Event</h5>
                <a href="requestEvent.jsp" class="btn btn-info mt-2">Open</a>
            </div>
        </div>

        <% if ("admin".equals(role)) { %>

        <div class="col-md-3">
            <div class="card glass p-4 text-center">
                <i class="bi bi-clipboard-data fs-1"></i>
                <h5 class="mt-2">Requests</h5>
                <a href="viewRequests.jsp" class="btn btn-success mt-2">Open</a>
            </div>
        </div>

        <div class="col-md-3">
            <div class="card glass p-4 text-center">
                <i class="bi bi-plus-circle fs-1"></i>
                <h5 class="mt-2">Add Event</h5>
                <a href="addEvent.html" class="btn btn-success mt-2">Add</a>
            </div>
        </div>

        <% } %>

    </div>

</div>
</body>
</html>