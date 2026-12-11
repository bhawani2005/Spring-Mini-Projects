<%@ page contentType="text/html;charset=UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Update Student</title>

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
					<div class="card-header bg-warning">
						<h4 class="mb-0">Update Student Details</h4>
					</div>
					<div class="card-body">

						<c:if test="${not empty student}">
							<form action="${pageContext.request.contextPath}/update"
								method="post">
								<input type="hidden" name="id" value="${student.id}">

								<div class="mb-3">
									<label for="name" class="form-label">Name</label> <input
										type="text" class="form-control" id="name" name="name"
										value="${student.name}" required>
								</div>

								<div class="mb-3">
									<label for="email" class="form-label">Email</label> <input
										type="email" class="form-control" id="email" name="email"
										value="${student.email}" required>
								</div>

								<div class="mb-3">
									<label for="course" class="form-label">Course</label> <input
										type="text" class="form-control" id="course" name="course"
										value="${student.course}" required>
								</div>

								<div class="d-flex justify-content-between">
									<a href="${pageContext.request.contextPath}/display"
										class="btn btn-outline-secondary">Back to List</a>
									<button type="submit" class="btn btn-warning">Update</button>
								</div>
							</form>
						</c:if>

						<c:if test="${empty student}">
							<div class="alert alert-warning mb-0" role="alert">Student
								not found.</div>
						</c:if>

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