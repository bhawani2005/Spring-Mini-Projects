
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Registration</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">
</head>
<body>

	<div class="container mt-5">
		<h3>User Registration</h3>

		<form action="registerData" method="post">

			<div class="mb-3">
				<label for="name" class="form-label">Name:</label> <input
					type="text" class="form-control" id="name" name="name" required>
			</div>

			<div class="mb-3">
				<label for="email" class="form-label">Email:</label> <input
					type="email" class="form-control" id="email" name="email" required>
			</div>

			<div class="mb-3">
				<label for="mobile" class="form-label">Mobile Number:</label> <input
					type="tel" class="form-control" id="mobile" name="mobile"
					pattern="[0-9]{10}" maxlength="10" required>
			</div>

			<div class="mb-3">
				<label class="form-label">Gender:</label>

				<div class="form-check">
					<input type="radio" class="form-check-input" id="male"
						name="gender" value="M" required> <label for="male"
						class="form-check-label">Male</label>
				</div>

				<div class="form-check">
					<input type="radio" class="form-check-input" id="female"
						name="gender" value="F"> <label for="female"
						class="form-check-label">Female</label>
				</div>
			</div>

			<div class="mb-3">
				<label for="password" class="form-label">Password:</label> <input
					type="password" class="form-control" id="password" name="password"
					required>
			</div>

			<button type="submit" class="btn btn-primary">Register</button>

		</form>
	</div>

</body>
</html>
