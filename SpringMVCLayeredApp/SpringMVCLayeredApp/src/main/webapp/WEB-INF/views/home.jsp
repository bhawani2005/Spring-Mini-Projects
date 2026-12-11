<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Student Management Application</title>

<!-- Bootstrap CSS -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">
</head>
<body class="bg-light">

	<!-- Navbar -->
	<nav class="navbar navbar-expand-lg navbar-dark bg-primary">
		<div class="container">
			<a class="navbar-brand" href="${pageContext.request.contextPath}/">Student
				Management</a>
		</div>
	</nav>

	<!-- Main Content -->
	<div class="container my-5">
		<div class="text-center mb-4">
			<h1 class="display-5 fw-bold">Student Management Application</h1>
			<h5 class="text-muted">Select an Operation</h5>
		</div>

		<div class="row justify-content-center g-4">
			<div class="col-md-4">
				<div class="card shadow-sm h-100 text-center">
					<div class="card-body d-flex flex-column">
						<h5 class="card-title">Insert Student</h5>
						<p class="card-text">Add a new student record.</p>
						<a href="${pageContext.request.contextPath}/insert"
							class="btn btn-primary mt-auto">Insert Student</a>
					</div>
				</div>
			</div>

			<div class="col-md-4">
				<div class="card shadow-sm h-100 text-center">
					<div class="card-body d-flex flex-column">
						<h5 class="card-title">Display All Students</h5>
						<p class="card-text">View the list of all students.</p>
						<a href="${pageContext.request.contextPath}/display"
							class="btn btn-success mt-auto">Display All Students</a>
					</div>
				</div>
			</div>

			<div class="col-md-4">
				<div class="card shadow-sm h-100 text-center">
					<div class="card-body d-flex flex-column">
						<h5 class="card-title">Search Student</h5>
						<p class="card-text">Find a student by their details.</p>
						<a href="${pageContext.request.contextPath}/search"
							class="btn btn-info text-white mt-auto">Search Student</a>
					</div>
				</div>
			</div>
		</div>

		<div class="alert alert-secondary text-center mt-5" role="alert">
			Update and Delete options are available from the student list.</div>
	</div>

	<!-- Bootstrap JS -->
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>