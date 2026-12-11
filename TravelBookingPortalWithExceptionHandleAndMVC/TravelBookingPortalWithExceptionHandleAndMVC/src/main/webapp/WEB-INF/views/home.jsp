<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>

<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Application Home\</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">

<style>
body {
	background-color: #f4f6f9;
}

.dashboard-card {
	border: none;
	transition: 0.3s;
}

.dashboard-card:hover {
	transform: translateY(-5px);
	box-shadow: 0 5px 15px rgba(0, 0, 0, 0.15);
}

.card-title {
	color: #0d6efd;
	font-weight: bold;
}

footer {
	margin-top: 60px;
}
</style>
</head>

<body>

	<!-- Navbar -->
	<nav class="navbar navbar-expand-lg navbar-dark bg-primary">
		<div class="container">
			<a class="navbar-brand fw-bold"
				href="home"> My Application </a>

			<a href="home" class="btn btn-light btn-sm"> Home </a>
		</div>
	</nav>

	<!-- Dashboard -->
	<div class="container mt-5">

		<div class="text-center mb-5">
			<h2 class="fw-bold">Welcome to Dashboard</h2>
			<p class="text-muted">Select an operation to continue</p>
		</div>

		<div class="row g-4">

			<!-- Flight -->
			<div class="col-md-4">
				<div class="card dashboard-card shadow-sm h-100">
					<div class="card-body text-center">
						<h5 class="card-title">Flight Management</h5>
						<p>Manage flight details and operations.</p>
						<a href="flight" class="btn btn-primary">Open Flight</a>
					</div>
				</div>
			</div>

			<!-- Hotel -->
			<div class="col-md-4">
				<div class="card dashboard-card shadow-sm h-100">
					<div class="card-body text-center">
						<h5 class="card-title">Hotel Management</h5>
						<p>Manage hotel details and bookings.</p>
						<a href="hotel" class="btn btn-primary">Open Hotel</a>
					</div>
				</div>
			</div>

			<!-- Payment -->
			<div class="col-md-4">
				<div class="card dashboard-card shadow-sm h-100">
					<div class="card-body text-center">
						<h5 class="card-title">Payment Management</h5>
						<p>Handle payment-related operations.</p>
						<a href="payment" class="btn btn-primary">Open Payment</a>
					</div>
				</div>
			</div>

			<!-- Ticket -->
			<div class="col-md-4">
				<div class="card dashboard-card shadow-sm h-100">
					<div class="card-body text-center">
						<h5 class="card-title">Ticket Management</h5>
						<p>Manage passenger tickets.</p>
						<a href="ticket" class="btn btn-primary">Open Ticket</a>
					</div>
				</div>
			</div>

			<!-- Passenger -->
			<div class="col-md-4">
				<div class="card dashboard-card shadow-sm h-100">
					<div class="card-body text-center">
						<h5 class="card-title">Passenger Management</h5>
						<p>Manage passenger information.</p>
						<a href="passenger" class="btn btn-primary">Open Passenger</a>
					</div>
				</div>
			</div>

			<!-- Booking -->
			<div class="col-md-4">
				<div class="card dashboard-card shadow-sm h-100">
					<div class="card-body text-center">
						<h5 class="card-title">Booking Management</h5>
						<p>Manage all booking operations.</p>
						<a href="booking" class="btn btn-primary">Open Booking</a>
					</div>
				</div>
			</div>

		</div>
	</div>

	<!-- Footer -->
	<footer class="text-center py-3 bg-dark text-white">
		<p class="mb-0">My Application &copy; 2026</p>
	</footer>
</body>
</html>
