<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<title>Home Page</title>

<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
    rel="stylesheet">

<style>
    body {
        background-color: #f4f6f9;
    }

    .navbar-brand {
        font-weight: bold;
    }

    .home-container {
        margin-top: 100px;
    }

    .card {
        border: none;
        border-radius: 15px;
        transition: transform 0.3s;
    }

    .card:hover {
        transform: translateY(-5px);
    }
</style>

</head>

<body>

<!-- Navigation Bar -->
<nav class="navbar navbar-expand-lg navbar-dark bg-primary shadow">
    <div class="container">

        <a class="navbar-brand" href="#">My Spring MVC Application</a>

        <button class="navbar-toggler" type="button"
            data-bs-toggle="collapse" data-bs-target="#navbarMenu">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="navbarMenu">
            <ul class="navbar-nav ms-auto">

                <li class="nav-item">
                    <a class="nav-link active" href="register">Register</a>
                </li>

                <li class="nav-item">
                    <a class="nav-link" href="contact">Contact Us</a>
                </li>

                <li class="nav-item">
                    <a class="nav-link" href="about">About</a>
                </li>

            </ul>
        </div>

    </div>
</nav>


<!-- Main Content -->
<div class="container home-container">

    <div class="text-center mb-5">
        <h1 class="display-5 fw-bold text-primary">
            Welcome to Our Application
        </h1>

        <p class="lead text-muted">
            Explore our application using the options below.
        </p>
    </div>


    <!-- Navigation Cards -->
    <div class="row justify-content-center g-4">

        <!-- Register Card -->
        <div class="col-md-4">
            <div class="card shadow-sm h-100">
                <div class="card-body text-center p-4">

                    <h4 class="text-primary">Register</h4>

                    <p class="text-muted">
                        Create a new account and join our application.
                    </p>

                    <a href="register" class="btn btn-primary">
                        Register Now
                    </a>

                </div>
            </div>
        </div>


        <!-- Contact Card -->
        <div class="col-md-4">
            <div class="card shadow-sm h-100">
                <div class="card-body text-center p-4">

                    <h4 class="text-success">Contact Us</h4>

                    <p class="text-muted">
                        Get in touch with us for any queries.
                    </p>

                    <a href="contact" class="btn btn-success">
                        Contact Us
                    </a>

                </div>
            </div>
        </div>


        <!-- About Card -->
        <div class="col-md-4">
            <div class="card shadow-sm h-100">
                <div class="card-body text-center p-4">

                    <h4 class="text-info">About</h4>

                    <p class="text-muted">
                        Learn more about our application.
                    </p>

                    <a href="about" class="btn btn-info text-white">
                        Learn More
                    </a>

                </div>
            </div>
        </div>

    </div>

</div>


<!-- Footer -->
<footer class="text-center text-muted mt-5 py-3">
    <p>&copy; 2026 My Spring MVC Application. All Rights Reserved.</p>
</footer>


<!-- Bootstrap JavaScript -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>