<%@page import="jakarta.servlet.http.HttpSession"%>
<%@page import="bean.studentBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
    HttpSession session2 = request.getSession(false);
    if (session2 == null || session2.getAttribute("username") == null) {
        response.sendRedirect("login.jsp");
    }
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Student</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.0.1/css/all.min.css" integrity="sha512-2SwdPD6INVrV/lHTZbO2nodKhrnDdJK9/kg2XD1r9uGqPo1cUbujc+IYdlYdEErWNu69gVcYgdxlmVmzTWnetw==" crossorigin="anonymous" referrerpolicy="no-referrer" />

<style>
    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: linear-gradient(135deg, #74ebd5, #9face6);
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        margin: 0;
    }

    .card {
        width: 450px;
        border-radius: 20px;
        box-shadow: 0 12px 25px rgba(0,0,0,0.2);
        background: white;
        padding: 30px;
        animation: fadeIn 0.7s ease;
        margin-top: 70px; /* to avoid navbar overlap */
    }

    h2 {
        text-align: center;
        margin-bottom: 25px;
        font-weight: bold;
        color: #333;
    }

    .form-control, .form-select {
        border-radius: 12px;
        padding: 12px;
    }

    .btn-primary {
        background: #6c63ff;
        border: none;
        border-radius: 12px;
        padding: 12px;
        font-weight: 600;
        width: 100%;
        transition: all 0.3s ease;
    }

    .btn-primary:hover {
        background: #4e4ac8;
        transform: translateY(-2px);
        box-shadow: 0 6px 15px rgba(0,0,0,0.2);
    }

    @keyframes fadeIn {
        from {opacity: 0; transform: translateY(-20px);}
        to {opacity: 1; transform: translateY(0);}
    }

    /* Navbar styling */
    .navbar {
        position: absolute;
        top: 0;
        width: 100%;
        background: rgba(0, 0, 0, 0.2);
        padding: 10px 20px;
    }
</style>
</head>
<body>
<%
    bean.studentBean bean=(bean.studentBean)request.getAttribute("bean");
%>

<nav class="navbar navbar-expand-lg">
  <div class="container-fluid justify-content-end">
    <div class="dropdown">
      <button class="btn btn-light dropdown-toggle" type="button" data-bs-toggle="dropdown" aria-expanded="false">
        <i class="fa-regular fa-circle-user"></i><%= session2.getAttribute("username") %>
      </button>
      <ul class="dropdown-menu dropdown-menu-end">
        <li><a class="dropdown-item" href="logoutServlet">Logout</a></li>
      </ul>
    </div>
  </div>
</nav>

<div class="card">
    <h2>Edit Student</h2>
    <form action="updateStudentA" method="post">
        <input type="hidden" name="id" value="${bean.id}">

        <div class="mb-3">
            <input type="text" class="form-control" name="name" placeholder="Enter name..." value="${bean.name}">
            <small class="text-danger">${nameErr}</small>
        </div>

        <div class="mb-3">
            <input type="number" class="form-control" name="age" placeholder="Enter age..." value="${bean.age}">
            <small class="text-danger">${ageErr}</small>
        </div>

        <div class="mb-3">
            <select class="form-select" name="course">
                <option value="">---Select Course---</option>
                <option value="bca" ${bean.course=='bca'?'selected="selected"':''}>BCA</option>
                <option value="mca" ${bean.course=='mca'?'selected="selected"':''}>MCA</option>
                <option value="btech" ${bean.course=='btech'?'selected="selected"':''}>B.Tech</option>
                <option value="mtech" ${bean.course=='mtech'?'selected="selected"':''}>M.Tech</option>
                <option value="bsc" ${bean.course=='bsc'?'selected="selected"':''}>BSc.IT</option>
            </select>
            <small class="text-danger">${courseErr}</small>
        </div>

        <div class="mb-3">
            <input type="email" class="form-control" name="email" placeholder="Enter email..." value="${bean.email}">
            <small class="text-danger">${emailErr}</small>
        </div>

        <button type="submit" class="btn btn-primary">Update Student</button>
    </form>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
