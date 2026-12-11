<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<title>User Registration</title>

<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
    rel="stylesheet">

<!-- Bootstrap Icons -->
<link rel="stylesheet"
    href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

<style>
    body {
        background-color: #f4f6f9;
    }

    .registration-card {
        max-width: 750px;
        margin: 40px auto;
        padding: 30px;
        border-radius: 12px;
        background: white;
        box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
    }

    .form-title {
        text-align: center;
        margin-bottom: 25px;
        font-weight: bold;
        color: #0d6efd;
    }

    .form-label {
        font-weight: 500;
    }
</style>

</head>

<body>

    <div class="container">

        <div class="registration-card">

            <h2 class="form-title">
                <i class="bi bi-person-plus-fill"></i>
                User Registration
            </h2>

            <form action="registerData" method="post">

                <!-- Name -->
                <div class="mb-3">
                    <label class="form-label">Full Name</label>
                    <input type="text"
                        class="form-control"
                        name="name"
                        placeholder="Enter your full name"
                        required>
                </div>

                <!-- Email -->
                <div class="mb-3">
                    <label class="form-label">Email Address</label>
                    <input type="email"
                        class="form-control"
                        name="email"
                        placeholder="Enter your email"
                        required>
                </div>

                <!-- Password -->
                <div class="mb-3">
                    <label class="form-label">Password</label>
                    <input type="password"
                        class="form-control"
                        name="password"
                        placeholder="Enter your password"
                        required>
                </div>

                <!-- Mobile Number -->
                <div class="mb-3">
                    <label class="form-label">Mobile Number</label>
                    <input type="tel"
                        class="form-control"
                        name="mobileNo"
                        placeholder="Enter your mobile number"
                        pattern="[0-9]{10}"
                        maxlength="10"
                        required>
                </div>

                <!-- Gender -->
                <div class="mb-3">
                    <label class="form-label">Gender</label>
                    <select class="form-select" name="gender" required>
                        <option value="">Select Gender</option>
                        <option value="Male">Male</option>
                        <option value="Female">Female</option>
                        <option value="Other">Other</option>
                    </select>
                </div>

                <!-- Date of Birth -->
                <div class="mb-3">
                    <label class="form-label">Date of Birth</label>
                    <input type="date"
                        class="form-control"
                        name="dateOfBirth"
                        required>
                </div>

                <!-- Address -->
                <div class="mb-3">
                    <label class="form-label">Address</label>
                    <textarea class="form-control"
                        name="address"
                        rows="3"
                        placeholder="Enter your address"
                        required></textarea>
                </div>

                <!-- City and State -->
                <div class="row">

                    <div class="col-md-6 mb-3">
                        <label class="form-label">City</label>
                        <input type="text"
                            class="form-control"
                            name="city"
                            placeholder="Enter your city"
                            required>
                    </div>

                    <div class="col-md-6 mb-3">
                        <label class="form-label">State</label>
                        <input type="text"
                            class="form-control"
                            name="state"
                            placeholder="Enter your state"
                            required>
                    </div>

                </div>

                <!-- Country -->
                <div class="mb-4">
                    <label class="form-label">Country</label>
                    <input type="text"
                        class="form-control"
                        name="country"
                        placeholder="Enter your country"
                        required>
                </div>

                <!-- Buttons -->
                <div class="d-grid gap-2">

                    <button type="submit"
                        class="btn btn-primary btn-lg">
                        <i class="bi bi-person-check-fill"></i>
                        Register
                    </button>

                    <a href="home"
                        class="btn btn-outline-secondary btn-lg">
                        <i class="bi bi-house-door-fill"></i>
                        Back to Home
                    </a>

                </div>

            </form>

        </div>

    </div>

    <!-- Bootstrap JavaScript -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>