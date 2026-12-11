<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<title>Contact Us</title>

<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
    rel="stylesheet">

<style>
    body {
        background-color: #f4f6f9;
    }

    .contact-container {
        margin-top: 50px;
        margin-bottom: 50px;
    }

    .contact-card {
        border: none;
        border-radius: 12px;
    }

    .contact-info {
        background-color: #0d6efd;
        color: white;
        border-radius: 12px;
    }

    .contact-info p {
        margin-bottom: 25px;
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
                    <a class="nav-link active" href="contact">Contact Us</a>
                </li>

                <li class="nav-item">
                    <a class="nav-link" href="about">About</a>
                </li>

            </ul>
        </div>

    </div>
</nav>


<!-- Contact Section -->
<div class="container contact-container">

    <div class="text-center mb-5">
        <h1 class="fw-bold text-primary">Contact Us</h1>
        <p class="text-muted">
            Have any questions? We would love to hear from you.
        </p>
    </div>

    <div class="row g-4">

        <!-- Contact Information -->
        <div class="col-md-5">

            <div class="contact-info p-4 h-100">

                <h3 class="mb-4">Get In Touch</h3>

                <p>
                    <strong>Email:</strong><br>
                    support@example.com
                </p>

                <p>
                    <strong>Phone:</strong><br>
                    +91 98765 43210
                </p>

                <p>
                    <strong>Address:</strong><br>
                    Hyderabad, Telangana, India
                </p>

                <p>
                    <strong>Working Hours:</strong><br>
                    Monday - Saturday<br>
                    9:00 AM - 6:00 PM
                </p>

            </div>

        </div>


        <!-- Contact Form -->
        <div class="col-md-7">

            <div class="card contact-card shadow-sm">

                <div class="card-body p-4">

                    <h3 class="mb-4">Send Us a Message</h3>

                    <form action="#" method="post">

                        <div class="mb-3">
                            <label class="form-label">Full Name</label>
                            <input type="text" class="form-control"
                                name="name" placeholder="Enter your name" required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Email Address</label>
                            <input type="email" class="form-control"
                                name="email" placeholder="Enter your email" required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Subject</label>
                            <input type="text" class="form-control"
                                name="subject" placeholder="Enter subject" required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Message</label>
                            <textarea class="form-control" name="message"
                                rows="5" placeholder="Write your message here..."
                                required></textarea>
                        </div>

                        <button type="submit" class="btn btn-primary w-100">
                            Send Message
                        </button>

                    </form>

                </div>

            </div>

        </div>

    </div>

    <div class="text-center mt-4">
        <a href="home" class="btn btn-outline-primary">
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