<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Search Student</title>

<!-- Bootstrap CSS -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">
</head>
<body class="bg-light">

	<!-- Navbar -->
	<nav class="navbar navbar-expand-lg navbar-dark bg-primary">
		<div class="container">
			<a class="navbar-brand"
				href="${pageContext.request.contextPath}/">Student Management</a>
		</div>
	</nav>

	<!-- Main Content -->
	<div class="container my-5">
		<div class="row justify-content-center">
			<div class="col-md-6">
				<div class="card shadow-sm">
					<div class="card-header bg-primary text-white">
						<h4 class="mb-0">Search Student By ID</h4>
					</div>
					<div class="card-body">
						<form action="${pageContext.request.contextPath}/find"
							method="get">

							<div class="mb-3">
								<label for="id" class="form-label">Enter ID</label> <input
									type="number" class="form-control" id="id" name="id"
									placeholder="Enter student ID" required>
							</div>

							<div class="d-flex justify-content-between">
								<a href="${pageContext.request.contextPath}/"
									class="btn btn-outline-secondary">Home</a>
								<button type="submit" class="btn btn-primary">Search</button>
							</div>
						</form>
					</div>
				</div>
			</div>
		</div>
	</div>

	<!-- Bootstrap JS -->
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>