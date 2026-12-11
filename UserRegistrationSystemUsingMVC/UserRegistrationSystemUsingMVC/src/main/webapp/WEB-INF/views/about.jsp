<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<title>About Us</title>

<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
    rel="stylesheet">

<style>
    body {
        background-color: #f4f6f9;
    }

    .hero-section {
        background: linear-gradient(135deg, #0d6efd, #6610f2);
        color: white;
        padding: 65px 20px;
        text-align: center;
    }

    .content-section {
        margin-top: 40px;
        margin-bottom: 50px;
    }

    .info-card {
        border: none;
        border-radius: 12px;
        transition: transform 0.3s;
    }

    .info-card:hover {
        transform: translateY(-5px);
    }
</style>

</head>

<body>

<!-- Navigation Bar -->
<nav class="navbar navbar-expand-lg navbar-dark bg-primary shadow">
    <div class="container">

        <a class="navbar-brand fw-bold" href="#">My Spring MVC Application</a>

        <button class="navbar-toggler" type="button"
            data-bs-toggle="collapse" data-bs-target="#navbarMenu">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="navbarMenu">
            <ul class="navbar-nav ms-auto">

                <li class="nav-item">
                    <a class="nav-link" href="register">Register</a>
                </li>

                <li class="nav-item">
                    <a class="nav-link" href="contact">Contact Us</a>
                </li>

                <li class="nav-item">
                    <a class="nav-link active" href="about">About</a>
                </li>

            </ul>
        </div>

    </div>
</nav>


<!-- Hero Section -->
<section class="hero-section">
    <div class="container">
        <h1 class="display-4 fw-bold">About Us</h1>
        <p class="lead">
            Welcome to My Spring MVC Application!
        </p>
        <p>
            We aim to provide a simple and user-friendly platform
            for managing user information.
        </p>
    </div>
</section>


<!-- About Content -->
<div class="container content-section">

    <div class="row g-4">

        <!-- Who We Are -->
        <div class="col-md-6">
            <div class="card info-card shadow-sm h-100">
                <div class="card-body p-4">
                    <h3 class="text-primary mb-3">Who We Are</h3>
                    <p class="text-muted">
                        We are a technology-focused team dedicated to
                        developing simple, reliable, and user-friendly
                        web applications.
                    </p>
                    <p class="text-muted">
                        This application demonstrates user registration,
                        user information management, and contact services
                        using Java and Spring MVC.
                    </p>
                </div>
            </div>
        </div>


        <!-- Our Mission -->
        <div class="col-md-6">
            <div class="card info-card shadow-sm h-100">
                <div class="card-body p-4">
                    <h3 class="text-success mb-3">Our Mission</h3>
                    <p class="text-muted">
                        Our mission is to build efficient and easy-to-use
                        web applications by applying modern technologies
                        and software development practices.
                    </p>
                </div>
            </div>
        </div>


        <!-- Our Vision -->
        <div class="col-md-6">
            <div class="card info-card shadow-sm h-100">
                <div class="card-body p-4">
                    <h3 class="text-info mb-3">Our Vision</h3>
                    <p class="text-muted">
                        Our vision is to continuously improve our
                        applications and deliver a better digital
                        experience to every user.
                    </p>
                </div>
            </div>
        </div>


        <!-- Technologies -->
        <div class="col-md-6">
            <div class="card info-card shadow-sm h-100">
                <div class="card-body p-4">
                    <h3 class="text-warning mb-3">Technologies Used</h3>

                    <span class="badge bg-primary m-1">Java</span>
                    <span class="badge bg-success m-1">Spring MVC</span>
                    <span class="badge bg-danger m-1">JSP</span>
                    <span class="badge bg-dark m-1">HTML</span>
                    <span class="badge bg-info text-dark m-1">CSS</span>
                    <span class="badge bg-secondary m-1">JavaScript</span>
                    <span class="badge bg-primary m-1">Bootstrap</span>
                </div>
            </div>
        </div>

    </div>


    <!-- Back to Home -->
    <div class="text-center mt-5">
        <a href="home" class="btn btn-primary px-4">
            Back to Home
        </a>
    </div>

</div>


<!-- Footer -->
<footer class="bg-dark text-white text-center py-3">
    <p class="mb-0">
        &copy; 2026 My Spring MVC Application. All Rights Reserved.
    </p>
</footer>


<!-- Bootstrap JavaScript -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>