<%@ page contentType="text/html;charset=UTF-8" %>

<%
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
    <title>Request Event</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">
</head>

<body class="bg-light">

<!-- NAVBAR -->
<nav class="navbar navbar-dark bg-dark px-4">
    <span class="navbar-brand">GCET Events</span>
    <a href="dashboard.jsp" class="btn btn-outline-light">Back</a>
</nav>

<!-- FORM -->
<div class="container mt-5 d-flex justify-content-center">

    <div class="card shadow p-4" style="width: 450px;">

        <h3 class="text-center mb-4">📩 Request New Event</h3>

        <form action="requestEvent" method="post">

            <!-- TITLE -->
            <div class="mb-3">
                <label class="form-label">Event Title</label>
                <input type="text" name="title" class="form-control" placeholder="Enter event title" required>
            </div>

            <!-- DESCRIPTION -->
            <div class="mb-3">
                <label class="form-label">Description</label>
                <textarea name="description" class="form-control" rows="3" placeholder="Enter description" required></textarea>
            </div>

            <!-- DATE -->
            <div class="mb-3">
                <label class="form-label">Date</label>
                <input type="date" name="date" class="form-control" required>
            </div>

            <!-- 🏫 DEPARTMENT -->
            <div class="mb-3">
                <label class="form-label">Department</label>
                <select name="department" class="form-control" required>
                    <option value="">Select Department</option>
                    <option>CSE</option>
                    <option>AIML</option>
                    <option>DS</option>
                    <option>CYBER</option>
                    <option>ECE</option>
                    <option>EEE</option>
                    <option>MECH</option>
                    <option>College Event</option>
                </select>
            </div>

            <!-- 🖼 IMAGE -->
            <div class="mb-3">
                <label class="form-label">Event Poster (Image URL)</label>
                <input type="text" name="image" class="form-control"
                       placeholder="Paste image URL here" required>
            </div>

            <!-- SUBMIT -->
            <button type="submit" class="btn btn-primary w-100">
                Send Request 🚀
            </button>

        </form>

    </div>

</div>

</body>
</html>