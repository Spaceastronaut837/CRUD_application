<%@page import="jakarta.servlet.http.HttpSession"%>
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
<title>Sort Students</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.0.1/css/all.min.css" integrity="sha512-2SwdPD6INVrV/lHTZbO2nodKhrnDdJK9/kg2XD1r9uGqPo1cUbujc+IYdlYdEErWNu69gVcYgdxlmVmzTWnetw==" crossorigin="anonymous" referrerpolicy="no-referrer" />

<style>
    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: linear-gradient(135deg, #89f7fe, #66a6ff);
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        margin: 0;
    }

    .card {
        width: 500px;
        border-radius: 20px;
        box-shadow: 0 12px 25px rgba(0,0,0,0.2);
        background: white;
        padding: 30px;
        animation: fadeIn 0.7s ease;
        margin-top: 70px; /* prevent overlap with navbar */
    }

    h2 {
        text-align: center;
        margin-bottom: 25px;
        font-weight: bold;
        color: #333;
    }

    label {
        font-weight: 600;
        margin-bottom: 8px;
        display: block;
    }

    .form-select {
        border-radius: 12px;
        padding: 10px;
    }

    .btn-sort {
        background: #6c63ff;
        border: none;
        border-radius: 12px;
        padding: 12px;
        font-weight: 600;
        width: 100%;
        transition: all 0.3s ease;
        margin-top: 15px;
    }

    .btn-sort:hover {
        background: #4e4ac8;
        transform: translateY(-2px);
        box-shadow: 0 6px 15px rgba(0,0,0,0.2);
    }

    @keyframes fadeIn {
        from {opacity: 0; transform: translateY(-20px);}
        to {opacity: 1; transform: translateY(0);}
    }

    /* Navbar */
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
    <h2>Sort Students</h2>
    <form action="sortStudentServlet" method="get">
        <div class="mb-3">
            <label for="col">You want to sort by:</label>
            <select id="col" name="col" class="form-select">
                <option value="name">Name</option>
                <option value="age">Age</option>
                <option value="course">Course</option>
                <option value="email">Email</option>     
            </select>
        </div>

        <div class="mb-3">
            <label for="order">And you want to sort in:</label>
            <select id="order" name="order" class="form-select">
                <option value="asc">Ascending</option>
                <option value="desc">Descending</option>
            </select>
        </div>
        <button type="submit" class="btn btn-sort">Sort</button>
    </form>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
