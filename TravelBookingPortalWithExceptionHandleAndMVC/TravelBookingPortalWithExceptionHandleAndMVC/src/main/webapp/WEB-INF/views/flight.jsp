<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>



<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Passenger Details</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">

</head>
<body class="bg-light">

	<div class="container mt-5">

		<div class="row justify-content-center">

			<div class="col-md-6">

				<div class="card shadow">

					<div class="card-header bg-primary text-white text-center">
						<h4>Flight Passenger Details</h4>
					</div>

					<div class="card-body">

						<form action="flightData" method="post">

							<div class="mb-3">
								<label class="form-label">Passenger Name</label> <input
									type="text" name="passengerName" class="form-control"
									value="Bhawani" required>
							</div>

							<div class="mb-3">
								<label class="form-label">Flight Number</label> <input
									type="text" name="flightNumber" class="form-control"
									value="AI202" required>
							</div>

							<div class="mb-3">
								<label class="form-label">Source</label> <input type="text"
									name="source" class="form-control" value="Hyderabad" required>
							</div>

							<div class="mb-3">
								<label class="form-label">Destination</label> <input type="text"
									name="destination" class="form-control" value="Delhi" required>
							</div>

							<div class="d-grid">
								<button type="submit" class="btn btn-primary">Submit
									Details</button>
							</div>

						</form>

					</div>
				</div>

			</div>
		</div>
	</div>

</body>
</html>
