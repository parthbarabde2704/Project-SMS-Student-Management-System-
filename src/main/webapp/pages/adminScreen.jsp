<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
    body {
        background: linear-gradient(135deg, #141e30, #243b55);
        min-height: 100vh;
    }

    .action-card {
        transition: 0.3s;
        cursor: pointer;
        border-radius: 16px;
        height: 100%;
    }

    .action-card:hover {
        transform: translateY(-6px);
        box-shadow: 0 12px 28px rgba(0,0,0,0.4);
    }
</style>

</head>
<body>

<nav class="navbar navbar-expand-lg navbar-dark bg-dark px-4">
    <a class="navbar-brand" href="adminDashboard">
        <img  height="40" class="me-2">🧑‍💻 Admin Panel
    </a>

    <div class="collapse navbar-collapse justify-content-end">
        <ul class="navbar-nav">
            <li class="nav-item"><a class="nav-link" href="adminLogin">Sign Out</a></li>
        </ul>
    </div>
</nav>

<div class="container py-5">

    <h2 class="text-white mb-4 text-center">Admin Actions</h2>

    <div class="row g-4 justify-content-center">

        <div class="col-md-4 col-sm-6">
            <a href="registerStudent" class="text-decoration-none">
                <div class="card action-card text-center p-4">
                    <h4>➕ Add Student</h4>
                    <p class="text-muted">Register a new student</p>
                </div>
            </a>
        </div>

        <div class="col-md-4 col-sm-6">
            <a href="viewStudents" class="text-decoration-none">
                <div class="card action-card text-center p-4">
                    <h4>👁 View Students</h4>
                    <p class="text-muted">View all registered students</p>
                </div>
            </a>
        </div>

        <div class="col-md-4 col-sm-6">
            <a href="payFees" class="text-decoration-none">
                <div class="card action-card text-center p-4">
                    <h4>💰 Pay Fees</h4>
                    <p class="text-muted">Collect or update student fees</p>
                </div>
            </a>
        </div>

        <div class="col-md-4 col-sm-6">
            <a href="shiftBatch" class="text-decoration-none">
                <div class="card action-card text-center p-4">
                    <h4>🔄 Shift Batch</h4>
                    <p class="text-muted">Move students to another batch</p>
                </div>
            </a>
        </div>

        <div class="col-md-4 col-sm-6">
            <a href="deleteStudent" class="text-decoration-none">
                <div class="card action-card text-center p-4">
                    <h4>🗑 Delete Student</h4>
                    <p class="text-muted">Remove a student</p>
                </div>
            </a>
        </div>

    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
