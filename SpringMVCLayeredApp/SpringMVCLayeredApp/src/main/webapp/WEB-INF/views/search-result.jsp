<%@ page contentType="text/html;charset=UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Search Result</title>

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
						<h4 class="mb-0">Search Result</h4>
					</div>
					<div class="card-body">

						<c:if test="${not empty student}">
							<table class="table table-bordered mb-0">
								<tbody>
									<tr>
										<th class="bg-light" style="width: 30%;">ID</th>
										<td>${student.id}</td>
									</tr>
									<tr>
										<th class="bg-light">Name</th>
										<td>${student.name}</td>
									</tr>
									<tr>
										<th class="bg-light">Email</th>
										<td>${student.email}</td>
									</tr>
									<tr>
										<th class="bg-light">Course</th>
										<td>${student.course}</td>
									</tr>
								</tbody>
							</table>
						</c:if>

						<c:if test="${empty student}">
							<div class="alert alert-warning mb-0" role="alert">Student
								not found.</div>
						</c:if>

					</div>
					<div class="card-footer d-flex justify-content-between">
						<a href="${pageContext.request.contextPath}/search"
							class="btn btn-outline-secondary">Search Again</a> <a
							href="${pageContext.request.contextPath}/" class="btn btn-primary">Home</a>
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