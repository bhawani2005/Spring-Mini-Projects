<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>All Students</title>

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
		<div class="card shadow-sm">
			<div
				class="card-header bg-primary text-white d-flex justify-content-between align-items-center">
				<h4 class="mb-0">All Student Details</h4>
				<a href="${pageContext.request.contextPath}/insert"
					class="btn btn-light btn-sm">+ Add Student</a>
			</div>
			<div class="card-body">
				<div class="table-responsive">
					<table class="table table-striped table-hover align-middle">
						<thead class="table-dark">
							<tr>
								<th>ID</th>
								<th>Name</th>
								<th>Email</th>
								<th>Course</th>
								<th class="text-center">Operations</th>
							</tr>
						</thead>
						<tbody>
							<c:forEach var="s" items="${students}">
								<tr>
									<td>${s.id}</td>
									<td>${s.name}</td>
									<td>${s.email}</td>
									<td>${s.course}</td>
									<td class="text-center"><a
										href="${pageContext.request.contextPath}/edit?id=${s.id}"
										class="btn btn-sm btn-warning">Update</a> <a
										href="${pageContext.request.contextPath}/delete?id=${s.id}"
										class="btn btn-sm btn-danger"
										onclick="return confirm('Delete this student?')">Delete</a></td>
								</tr>
							</c:forEach>

							<c:if test="${empty students}">
								<tr>
									<td colspan="5" class="text-center text-muted">No students
										found.</td>
								</tr>
							</c:if>
						</tbody>
					</table>
				</div>
			</div>
			<div class="card-footer">
				<a href="${pageContext.request.contextPath}/"
					class="btn btn-outline-secondary">Home</a>
			</div>
		</div>
	</div>

	<!-- Bootstrap JS -->
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>