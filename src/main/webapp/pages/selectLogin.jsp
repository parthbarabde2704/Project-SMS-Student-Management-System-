<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login Portal</title>

<!-- Bootstrap 5 CDN -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
    body {
        background: url("images/institute.jpg") no-repeat center center/cover;
        height: 100vh;
    }
    .overlay {
        background: rgba(0, 0, 0, 0.6);
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
    }
    .login-box 
    {
    background: rgba(255, 255, 255, 0.15);
    backdrop-filter: blur(12px);
    -webkit-backdrop-filter: blur(12px);
    padding: 30px;
    border-radius: 15px;
    width: 100%;
    max-width: 700px;
    box-shadow: 0 0 25px rgba(0,0,0,0.4);
    border: 1px solid rgba(255,255,255,0.3);
    color: #fff;
	}
    
    .login-option {
        transition: 0.3s;
        cursor: pointer;
    }
    .login-option:hover {
        transform: translateY(-5px);
        box-shadow: 0 10px 20px rgba(0,0,0,0.3);
    }
</style>

</head>
<body>

<div class="overlay">
    <div class="login-box text-center">
        <h2 class="mb-4">Welcome to School Portal</h2>
        <p class="text-muted mb-4">Select your login type</p>

        <div class="row g-3">

            <div class="col-md-3 col-6">
                <a href="studentLogin.jsp" class="text-decoration-none text-dark">
                    <div class="card login-option">
                        <div class="card-body">
                            <h5>Student</h5>
                        </div>
                    </div>
                </a>
            </div>

            <div class="col-md-3 col-6">
                <a href="parentLogin.jsp" class="text-decoration-none text-dark">
                    <div class="card login-option">
                        <div class="card-body">
                            <h5>Parent</h5>
                        </div>
                    </div>
                </a>
            </div>

            <div class="col-md-3 col-6">
                <a href="teacherLogin.jsp" class="text-decoration-none text-dark">
                    <div class="card login-option">
                        <div class="card-body">
                            <h5>Teacher</h5>
                        </div>
                    </div>
                </a>
            </div>

            <div class="col-md-3 col-6">
                <a href="adminLogin" class="text-decoration-none text-dark">
                    <div class="card login-option">
                        <div class="card-body">
                            <h5>Admin</h5>
                        </div>
                    </div>
                </a>
            </div>

        </div>
    </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
