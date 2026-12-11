<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Success</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
    rel="stylesheet">

</head>

<body class="bg-light">

    <div class="container mt-5">

        <div class="row justify-content-center">

            <div class="col-md-6">

                <div class="card shadow text-center">

                    <div class="card-body p-5">

                        <div class="mb-3">
                            <h1 class="text-success display-3">&#10004;</h1>
                        </div>

                        <h2 class="text-success">Success!</h2>

                        <h5 class="mt-3">
                            ${successTitle}
                        </h5>

                        <p class="text-muted mt-3">
                            ${successMessage}
                        </p>

                        <a href="home" class="btn btn-success mt-3">
                            Go to Home
                        </a>

                    </div>

                </div>

            </div>

        </div>

    </div>

</body>
</html>
