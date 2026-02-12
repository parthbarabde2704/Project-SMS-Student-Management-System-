<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Pay Fees</title>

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
        <img  class="me-2">🧑‍💻 Admin Panel
    </a>
</nav>

<div class="container py-5">
    <div class="glass-card p-4 col-md-8 mx-auto">

        <h3 class="mb-4 text-center">Pay Fees</h3>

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

        <form action="processFees" method="post">

            <!-- Select Student -->
            <div class="mb-3">
                <label>Select Student</label>
                <select class="form-select" id="studentSelect" onchange="fillStudent()" required>
                    <option value="">-- Select Student --</option>
                    <c:forEach var="s" items="${students}">
                        <option value="${s.id}"
                                data-name="${s.name}"
                                data-email="${s.email}"
                                data-fees="${s.feesPaid}"
                                data-batch="${s.batchNo}">
                            ${s.name} (${s.email}) - Batch ${s.batchNo}
                        </option>
                    </c:forEach>
                </select>
            </div>

            <input type="hidden" name="id" id="studentId" value="${s.id}">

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
                    <label>Already Paid</label>
                    <input type="text" id="paid" class="form-control" readonly>
                </div>
            </div>

            <div class="mb-3">
                <label>Add Amount</label>
                <input type="number" step="0.01" name="amount" class="form-control" required max="30000">
            </div>

            <div class="d-grid">
                <button type="submit" class="btn btn-success">Update Fees</button>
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
    document.getElementById("paid").value = opt.dataset.fees || "";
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
