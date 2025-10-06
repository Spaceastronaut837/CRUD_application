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
<title>Add / Edit Student</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.0.1/css/all.min.css" integrity="sha512-2SwdPD6INVrV/lHTZbO2nodKhrnDdJK9/kg2XD1r9uGqPo1cUbujc+IYdlYdEErWNu69gVcYgdxlmVmzTWnetw==" crossorigin="anonymous" referrerpolicy="no-referrer" />
<style>
    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: linear-gradient(to right, #74ebd5, #acb6e5);
        height: 100vh;
        margin: 0;
        display: flex;
        justify-content: center;
        align-items: center;
    }

    form {
        background: #fff;
        padding: 40px 30px;
        border-radius: 15px;
        box-shadow: 0 10px 25px rgba(0,0,0,0.2);
        width: 350px;
        display: flex;
        flex-direction: column;
        margin-top: 70px; /* keep form below navbar */
    }

    input[type="text"],
    input[type="number"],
    input[type="email"],
    select {
        padding: 12px 15px;
        margin-bottom: 20px;
        border-radius: 8px;
        border: 1px solid #ccc;
        outline: none;
        font-size: 16px;
        transition: 0.3s;
    }

    input[type="text"]:focus,
    input[type="number"]:focus,
    input[type="email"]:focus,
    select:focus {
        border-color: #6c63ff;
        box-shadow: 0 0 5px rgba(108, 99, 255, 0.5);
    }

    label {
        font-weight: bold;
        margin-bottom: 5px;
    }

    span.error {
        color: red;
        font-size: 14px;
    }

    input[type="submit"] {
        background: #6c63ff;
        color: #fff;
        border: none;
        padding: 12px;
        border-radius: 8px;
        font-size: 16px;
        cursor: pointer;
        transition: 0.3s;
    }

    input[type="submit"]:hover {
        background: #574fd6;
        transform: translateY(-2px);
        box-shadow: 0 5px 15px rgba(0,0,0,0.2);
    }

    select option {
        color: #000;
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
    <!-- Navbar with logout dropdown -->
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

    <!-- Student Form -->
    <form action="studentRegServlet">
        <input type="text" name="name" placeholder="Enter the name...." value="${s.name }"> ${nameErr }
        <input type="number" name="age" placeholder="Enter the age...." value="${s.age }"> ${ageErr }
        <select name="course">
            <option value="">---Select Course---</option>
            <option value="bca" ${s.course=='bca'?'selected="selected"':''}>BCA</option>
            <option value="mca" ${s.course=='mca'?'selected="selected"':''}>MCA</option>
            <option value="btech" ${s.course=='btech'?'selected="selected"':''}>B.Tech</option>
            <option value="mtech" ${s.course=='mtech'?'selected="selected"':''}>M.Tech</option>
            <option value="bsc" ${s.course=='bsc'?'selected="selected"':''}>BSc.IT</option>
        </select> ${courseErr }
        <label>Enter your email</label>
        <input type="email" name="email" value="${s.email }"> ${emailErr }
        <input type="submit" value="Submit">
    </form>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
