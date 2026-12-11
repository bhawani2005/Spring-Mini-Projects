<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>User Dashboard</title>

<!-- Bootstrap 5.3 CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
    rel="stylesheet">

<style>
    body {
        background-color: #f4f6f9;
    }

    .navbar-brand {
        font-weight: bold;
    }

    .main-container {
        max-width: 850px;
        margin: 50px auto;
    }

    .card {
        border: none;
        border-radius: 12px;
    }

    .result-box {
        background-color: #f8f9fa;
        border-radius: 8px;
        padding: 15px;
        margin-top: 15px;
    }
</style>

<script>
let getData = () => {

    fetch("userList")
        .then(response => response.json())
        .then(data => {

            console.log(data);

            let result = "";

            data.forEach(name => {
                result += `
                    <div class="alert alert-light border mb-2">
                        <strong>Name:</strong> \${name}
                    </div>
                `;
            });

            document.getElementById("userResult").innerHTML = result;
        })
        .catch(error => console.log(error));
};


let getUser = () => {

    let username = document.getElementById("username").value;

    if (username.trim() === "") {
        document.getElementById("userDetailsResult").innerHTML =
            '<div class="alert alert-warning">Please enter a username.</div>';
        return;
    }

    fetch("userDetails?username=" + encodeURIComponent(username))
        .then(response => response.json())
        .then(user => {

            let result = `
                <div class="card shadow-sm mt-3">
                    <div class="card-body">
                        <h5 class="card-title text-success">User Details</h5>
                        <p><strong>Name:</strong> \${user.name}</p>
                        <p><strong>Email:</strong> \${user.email}</p>
                        <p><strong>Mobile No.:</strong> \${user.mobileNumber}</p>
                        <p><strong>Gender:</strong> \${user.gender}</p>
                        <p><strong>Date Of Birth:</strong> \${user.dateOfBirth}</p>
                        <p><strong>Address:</strong> \${user.address}</p>
                        <p><strong>City:</strong> \${user.city}</p>
                        <p><strong>State:</strong> \${user.state}</p>
                        <p><strong>Country:</strong> \${user.country}</p>
                    </div>
                </div>
            `;

            document.getElementById("userDetailsResult").innerHTML = result;
        })
        .catch(error => {

            console.log(error);

            document.getElementById("userDetailsResult").innerHTML =
                '<div class="alert alert-danger">Unable to fetch user details.</div>';
        });
};
</script>

</head>

<body>

<!-- Navbar -->
<nav class="navbar navbar-dark bg-primary shadow">
    <div class="container">
        <a class="navbar-brand" href="#">User Management System</a>
    </div>
</nav>


<div class="container main-container">

    <!-- Success Message -->
    <div class="text-center mb-4">
        <h2 class="fw-bold text-primary">Welcome!</h2>
        <p class="text-success fs-5">${msg}</p>
    </div>


    <!-- User List Card -->
    <div class="card shadow-sm mb-4">

        <div class="card-body p-4">

            <h4 class="card-title mb-3">All Registered Users</h4>

            <p class="text-muted">
                Click the button below to view all registered users.
            </p>

            <button type="button" class="btn btn-primary"
                onclick="getData()">
                View User List
            </button>

            <div id="userResult" class="result-box mt-3">
                <p class="text-muted mb-0">User list will appear here.</p>
            </div>

        </div>
    </div>


    <!-- Search User Card -->
    <div class="card shadow-sm mb-4">

        <div class="card-body p-4">

            <h4 class="card-title mb-3">Search User Details</h4>

            <label for="username" class="form-label">
                Enter User Name
            </label>

            <div class="input-group">
                <input type="text" class="form-control"
                    name="uName" id="username"
                    placeholder="Enter username">

                <button type="button" class="btn btn-success"
                    onclick="getUser()">
                    Get Details
                </button>
            </div>

            <div id="userDetailsResult"></div>

        </div>
    </div>


    <!-- Back Button -->
    <div class="text-center">
        <a href="register" class="btn btn-outline-primary">
            Back to Register Page
        </a>
    </div>

</div>


<!-- Bootstrap JavaScript -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>