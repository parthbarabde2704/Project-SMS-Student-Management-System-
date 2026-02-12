<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Students</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
    body {
        background: linear-gradient(135deg, #0f2027, #203a43, #2c5364);
        min-height: 100vh;
    }

    .table-card {
        background: rgba(255,255,255,0.15);
        backdrop-filter: blur(10px);
        border-radius: 16px;
        box-shadow: 0 8px 32px rgba(0,0,0,0.4);
        border: 1px solid rgba(255,255,255,0.3);
        padding: 5px;
        color: #fff;
    }

    table th {
        background: rgba(255,255,255,0.25) !important;
        color: #fff;
        text-transform: uppercase;
        font-size: 0.85rem;
        letter-spacing: 1px;
    }

    table td {
        color: #fff;
    }

    tr:hover {
        background: rgba(255,255,255,0.15);
    }

    .status-badge {
        padding: 5px 10px;
        border-radius: 12px;
        font-size: 0.8rem;
        font-weight: bold;
    }

    .status-Active { background: #28a745; }
    .status-Inactive { background: #dc3545; }
    .status-Completed { background: #17a2b8; }
</style>

</head>
<body>

<!-- Admin Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark bg-dark px-4">
    <a class="navbar-brand" href="adminDashboard">
        <img  height="40" class="me-2">🧑‍💻 Admin Panel
    </a>

    <div class="collapse navbar-collapse justify-content-end">
        <ul class="navbar-nav">
            <li class="nav-item"><a class="nav-link" href="registerStudent">Register Student</a></li>
            <li class="nav-item"><a class="nav-link active" href="viewStudents">View Students</a></li>
            <li class="nav-item"><a class="nav-link text-danger" href="adminLogin">Sign Out</a></li>
        </ul>
    </div>
</nav>

<div class="container py-5">
    <div class="table-card">
        <h3 class="mb-4">Student Records</h3>

        <div class="table-responsive">
            <table class="table  align-middle text-center">
                <thead>
                    <tr>
                        <th>Name</th>
                        <th>Address</th>
                        <th>College</th>
                        <th>Course</th>
                        <th>Age</th>
                        <th>Joining</th>
                        <th>Batch No</th>
                        <th>Batch Mode</th>
                        <th>Fees Paid</th>
                        <th>Email</th>
                        <th>Status</th>
                     
                    </tr>
                </thead>

                <tbody>
                    <c:forEach var="s" items="${data}">
                        <tr>
                            <td>${s.name}</td>
                            <td>${s.address}</td>
                            <td>${s.clgName}</td>
                            <td>${s.course}</td>
                            <td>${s.age}</td>
                            <td>${s.joiningDate}</td>
                            <td>${s.batchNo}</td>
                            <td>${s.batchMode}</td>
                            <td>₹${s.feesPaid}</td>
                            <td>${s.email}</td>
                            <td>
                            
                                <span class="status-badge status-${s.status}">
                                    ${s.status}
                                </span>
                            </td>
                           
                            </td>
                        </tr>
                    </c:forEach>

                    <c:if test="${empty data}">
                        <tr>
                            <td colspan="11" class="text-muted text-center">No student records found</td>
                        </tr>
                    </c:if>
                </tbody>
            </table>
        </div>
    </div>
</div>

</body>
</html>
