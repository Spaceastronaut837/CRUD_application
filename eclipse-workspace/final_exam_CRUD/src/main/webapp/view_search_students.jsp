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
<title>Search Students</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">

<style>
    body {
        background: linear-gradient(135deg, #4facfe, #00f2fe);
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
        margin: 0;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }

    .search-wrapper {
        text-align: center;
        margin-top: 80px; /* keeps it below navbar */
    }

    .search-container {
        background: #fff;
        padding: 15px 25px;
        border-radius: 50px;
        box-shadow: 0 8px 25px rgba(0,0,0,0.2);
        display: flex;
        align-items: center;
        transition: all 0.3s ease;
        margin-bottom: 15px;
    }

    .search-container:hover {
        transform: scale(1.03);
        box-shadow: 0 12px 30px rgba(0,0,0,0.25);
    }

    .search-container input[type="text"] {
        border: none;
        outline: none;
        padding: 10px 15px;
        font-size: 16px;
        border-radius: 30px;
        flex: 1;
    }

    .search-container button {
        background: #2575fc;
        border: none;
        color: white;
        padding: 10px 15px;
        border-radius: 50%;
        cursor: pointer;
        transition: background 0.3s ease;
        font-size: 16px;
        margin-left: 10px;
    }

    .search-container button:hover {
        background: #1a5edb;
    }

    .radio-options {
        background: rgba(255,255,255,0.9);
        padding: 10px 20px;
        border-radius: 30px;
        box-shadow: 0 6px 18px rgba(0,0,0,0.15);
        display: inline-block;
        font-size: 15px;
        font-weight: 500;
    }

    .radio-options label {
        margin: 0 10px;
        cursor: pointer;
    }

    .radio-options input {
        margin-right: 5px;
        accent-color: #2575fc;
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

<!-- Navbar with username + logout -->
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

<!-- Search Form -->
<div class="search-wrapper">
    <form action="searchStudent">
        <div class="search-container">
            <input type="text" name="SBE" placeholder="Search for a student...">
            <button type="submit"><i class="fa-solid fa-magnifying-glass"></i></button>
        </div>

        <div class="radio-options">
            <label>Search by:</label>
            <label><input type="radio" value="name" name="sc"> Name</label>
            <label><input type="radio" value="email" name="sc"> Email</label>
        </div>
    </form>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
