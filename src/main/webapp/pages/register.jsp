<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>

<style>
    body {
        background: url("images/institute.jpg") no-repeat center center/cover;
        min-height: 100vh;
    }

    .overlay {
        background: rgba(0,0,0,0.5);
        min-height: 100vh;
        padding-top: 80px;
    }

    .glass-card {
        background: rgba(255, 255, 255, 0.15);
        backdrop-filter: blur(20px);
        -webkit-backdrop-filter: blur(12px);
        border-radius: 16px;
        box-shadow: 0 8px 32px rgba(0,0,0,0.3);
        border: 1px solid rgba(255,255,255,0.3);
        color: #fff;
    }

    .glass-card label,
    .glass-card h3 {
        color: #fff;
    }

    .glass-card .form-control,
    .glass-card .form-select {
        background: rgba(255,255,255,0.25);
        border: none;
        color: #000;
    }

    .glass-card .form-control::placeholder {
        color: #555;
    }
</style>



<meta charset="UTF-8">
<title>Register Student</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

</head>
<body>

<nav class="navbar navbar-expand-lg navbar-dark bg-dark px-4">
    <a class="navbar-brand" href="adminDashboard">
        <img height="40" class="me-2"> 🧑‍💻 Admin Panel
    </a>

    <div class="collapse navbar-collapse justify-content-end">
        <ul class="navbar-nav">

            <li class="nav-item">
                <a class="nav-link active"">Register Student</a>
            </li>

            <li class="nav-item">
                <a class="nav-link" href="viewStudents">View Students</a>
            </li>

            <li class="nav-item">
                <a class="nav-link text-danger" href="adminLogin">Sign Out</a>
            </li>

        </ul>
    </div>
</nav>

<div class="overlay">
	    <div class="container">
	        <div class="glass-card p-4">
	
	        <h3 class="mb-4">Student Registration</h3>
	
	        <form action="saveStudent" method="post">
	
	            <div class="row mb-3">
	                <div class="col-md-6">
	                    <label>Name</label>
	                    <input type="text" name="name" class="form-control" required>
	                </div>
	                <div class="col-md-6">
	                    <label>Address</label>
	                    <input type="text" name="address" class="form-control">
	                </div>
	            </div>
	
	            <div class="row mb-3">
	                <div class="col-md-6">
	                    <label>College Name</label>
	                    <input type="text" name="clgName" class="form-control">
	                </div>
	                <div class="col-md-3">
	                    <label>Age</label>
	                    <input type="number" name="age" class="form-control">
	                </div>
	                <div class="col-md-3">
	                    <label>Joining Date</label>
	                    <input type="date" name="joiningDate" class="form-control">
	                </div>
	            </div>
	
	            <!-- Course Radio Buttons -->
	            <div class="mb-3">
	                <label class="form-label d-block">Course</label>
	
	                <div class="form-check form-check-inline">
	                    <input class="form-check-input" type="radio" name="course" value="Java" required>
	                    <label class="form-check-label">Java</label>
	                </div>
	
	                <div class="form-check form-check-inline">
	                    <input class="form-check-input" type="radio" name="course" value="Python">
	                    <label class="form-check-label">Python</label>
	                </div>
	
	                <div class="form-check form-check-inline">
	                    <input class="form-check-input" type="radio" name="course" value="Cloud">
	                    <label class="form-check-label">Cloud</label>
	                </div>
	
	                <div class="form-check form-check-inline">
	                    <input class="form-check-input" type="radio" name="course" value="Data Science">
	                    <label class="form-check-label">Data Science</label>
	                </div>
	
	                <div class="form-check form-check-inline">
	                    <input class="form-check-input" type="radio" name="course" value="Testing">
	                    <label class="form-check-label">Testing</label>
	                </div>
	                
	            </div>
	            
	                  <div class="col-md-4">
	                    <label>Batch No</label>
	                    <input type="text" step="0.01" name="batchNo" class="form-control">
	                </div>
	
	            <div class="row mb-3">
	                <div class="col-md-4">
	                    <label>Batch Mode</label>
	                    <select name="batchMode" class="form-select">
	                        <option>Online</option>
	                        <option>Offline</option>
	                        <option>Hybrid</option>
	                    </select>
	                </div>
	                <div class="col-md-4">
	                    <label>Fees Paid</label>
	                    <input type="number" step="0.01" name="feesPaid" class="form-control">
	                </div>
	                <div class="col-md-4">
	                    <label>Status</label>
	                    <select name="status" class="form-select">
	                        <option>Active</option>
	                        <option>Inactive</option>
	                        <option>Completed</option>
	                    </select>
	                </div>
	            </div>
	
	            <div class="mb-3">
				    <label>Email</label>
				    <input type="email" id="email" name="email" class="form-control" required onkeyup="checkEmail()">
				    <small id="emailMsg"></small>
				</div>
	            
	                <div class="col-md-6">
	                    <label>Password</label>
	                    <input type="password" name="password" class="form-control" required>
	                </div>
	            </div>
	
	            <div class="d-grid">
	                <button type="submit" class="btn btn-primary">Register Student</button>
	            </div>
	
	        </form>
	    </div>
	</div>
</div>


<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

<script>

function checkEmail() {
    var email = document.getElementById("email").value;
    var msg = document.getElementById("emailMsg");

    if (email.length < 5) {
        msg.innerHTML = "";
        return;
    }

    var xhr = new XMLHttpRequest();
    xhr.open("GET", "${pageContext.request.contextPath}/checkEmail?email=" + encodeURIComponent(email), true);
    xhr.onreadystatechange = function () {
        if (xhr.readyState === 4) {
            console.log("Status:", xhr.status, "Response:", xhr.responseText); // debug

            if (xhr.status === 200) {
                if (xhr.responseText.trim() === "exists") {
                    msg.innerHTML = "❌ Email already exists";
                    msg.style.color = "red";
                } else if (xhr.responseText.trim() === "available") {
                    msg.innerHTML = "✅ Email available";
                    msg.style.color = "green";
                } else {
                    msg.innerHTML = "⚠️ Unexpected response";
                    msg.style.color = "orange";
                }
            }
        }
    };
    xhr.send();
}



</script>
</body>
</html>
