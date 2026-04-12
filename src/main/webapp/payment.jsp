<%@ page contentType="text/html;charset=UTF-8" %>
<%
    String eventId = request.getParameter("id");
    String user = (String) session.getAttribute("user");

    if (user == null) {
        response.sendRedirect("login.html");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Payment</title>

    <script src="https://checkout.razorpay.com/v1/checkout.js"></script>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">
</head>

<body class="bg-light d-flex justify-content-center align-items-center vh-100">

<div class="card p-4 shadow text-center">

    <h3>Complete Payment 💳</h3>
    <p><b>Event ID:</b> <%= eventId %></p>
    <p><b>User:</b> <%= user %></p>

    <button id="payBtn" class="btn btn-success w-100">Pay ₹100</button>

</div>

<script>

var options = {
	    "key": "rzp_test_SYwhHsVZirKl3j",
	    "amount": "10000",
	    "currency": "INR",
	    "name": "GCET Events",
	    "description": "Event Registration",

	    "handler": function (response){
	        alert("Payment Successful ✅");
	        window.location.href =
	            "savePayment?event_id=<%= eventId %>&payment_id=" + response.razorpay_payment_id;
	    },

	    "modal": {
	        "ondismiss": function(){
	            alert("Payment cancelled ❌");
	        }
	    },

	    "theme": {
	        "color": "#3399cc"
	    }
	};

	// ✅ CREATE ONLY ONCE
	var rzp = new Razorpay(options);

	// ✅ HANDLE FAILURE ONLY ONCE
	rzp.on('payment.failed', function (response){
	    alert("Payment Failed ❌\nReason: " + response.error.description);
	});

	// BUTTON CLICK
	document.getElementById('payBtn').onclick = function(e){
	    rzp.open();
	    e.preventDefault();
	};

</script>

</body>
</html>