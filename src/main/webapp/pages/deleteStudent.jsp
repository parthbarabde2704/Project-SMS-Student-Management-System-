<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Delete Student</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
    body {
        background: linear-gradient(135deg, #141e30, #243b55);
        min-height: 100vh;
    }

    .glass-card {
        background: rgba(255,255,255,0.15);
        backdrop-filter: blur(12px);
        border-radius: 16px;
        box-shadow: 0 8px 32px rgba(0,0,0,0.4);
        border: 1px solid rgba(255,255,255,0.3);
        color: #fff;
    }

    label { color: #fff; }
</style>

</head>
<body>

<nav class="navbar navbar-expand-lg navbar-dark bg-dark px-4">
    <a class="navbar-brand" href="adminDashboard">
        <img class="me-2">🧑‍💻 Admin Panel
    </a>
</nav>

<div class="container py-5">
    <div class="glass-card p-4 col-md-8 mx-auto">

        <h3 class="mb-4 text-center text-danger">Delete Student</h3>

        <!-- Batch Filter -->
        <div class="mb-3">
            <label>Select Batch</label>
            <select class="form-select" id="batchFilter" onchange="filterStudents()">
                <option value="">All Batches</option>
                <c:forEach var="b" items="${batches}">
                    <option value="${b}">${b}</option>
                </c:forEach>
            </select>
        </div>

        <form action="processDelete" method="post">

            <div class="mb-3">
                <label>Select Student</label>
                <select class="form-select" id="studentSelect" onchange="fillStudent()" required>
                    <option value="">-- Select Student --</option>
                    <c:forEach var="s" items="${students}">
                        <option value="${s.id}"
                                data-name="${s.name}"
                                data-email="${s.email}"
                                data-course="${s.course}"
                                data-batch="${s.batchNo}">
                            ${s.name} (${s.email}) - Batch ${s.batchNo}
                        </option>
                    </c:forEach>
                </select>
            </div>

            <input type="hidden"  name="id" id="studentId" value="${s.id}">

            <div class="row mb-3">
                <div class="col-md-4">
                    <label>Name</label>
                    <input type="text" id="name" class="form-control" readonly>
                </div>
                <div class="col-md-4">
                    <label>Email</label>
                    <input type="text" id="email" class="form-control" readonly>
                </div>
                <div class="col-md-4">
                    <label>Course</label>
                    <input type="text" id="course" class="form-control" readonly>
                </div>
            </div>

            <div class="alert alert-warning text-dark">
                ⚠️ This action is irreversible. The student record will be permanently deleted.
            </div>

            <div class="d-grid">
                <button type="submit" class="btn btn-danger">Delete Student</button>
                
            </div>

        </form>

    </div>
</div>

<script>
function fillStudent() {
    const sel = document.getElementById("studentSelect");
    const opt = sel.options[sel.selectedIndex];

    document.getElementById("studentId").value = opt.value;
    document.getElementById("name").value = opt.dataset.name || "";
    document.getElementById("email").value = opt.dataset.email || "";
    document.getElementById("course").value = opt.dataset.course || "";
}

function filterStudents() {
    const batch = document.getElementById("batchFilter").value;
    const sel = document.getElementById("studentSelect");

    for (let i = 0; i < sel.options.length; i++) {
        const opt = sel.options[i];
        if (!opt.dataset.batch) continue;

        opt.hidden = batch && opt.dataset.batch !== batch;
    }

    sel.selectedIndex = 0;
    fillStudent();
}
</script>

</body>
</html>
