<%@page import="jakarta.servlet.http.HttpSession"%>
<%@page import="java.util.ArrayList"%>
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
<title>View Students</title>
<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.0.1/css/all.min.css" integrity="sha512-2SwdPD6INVrV/lHTZbO2nodKhrnDdJK9/kg2XD1r9uGqPo1cUbujc+IYdlYdEErWNu69gVcYgdxlmVmzTWnetw==" crossorigin="anonymous" referrerpolicy="no-referrer" />

<style>
    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: #f0f2f5;
        padding-top: 80px; /* leaves space for navbar */
    }

    h1 {
        text-align: center;
        margin-bottom: 30px;
        color: #333;
    }

    table {
        background: #fff;
        border-radius: 10px;
        overflow: hidden;
        box-shadow: 0 5px 15px rgba(0,0,0,0.1);
    }

    th {
        background: #6c63ff;
        color: #fff;
        text-align: center;
    }

    td {
        text-align: center;
    }

    tbody tr:hover {
        background-color: #f1f1f1;
        transition: 0.3s;
    }

    .btn-update {
        background-color: #28a745;
        color: #fff;
    }

    .btn-update:hover {
        background-color: #218838;
    }

    .btn-delete {
        background-color: #dc3545;
        color: #fff;
    }

    .btn-delete:hover {
        background-color: #c82333;
    }

    /* Navbar */
    .navbar {
        position: fixed;
        top: 0;
        width: 100%;
        background: rgba(0, 0, 0, 0.2);
        padding: 10px 20px;
        z-index: 1000;
    }
</style>
</head>
<body>
<%
    dao.StudentDao dao=new dao.StudentDao();
    int by=(int)request.getAttribute("by");
    int order=(int)request.getAttribute("order");
    ArrayList<bean.studentBean> list=dao.getAllRecords(by,order);
%>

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

<div class="container">
    <h1>Student Records</h1>
    <div class="table-responsive">
        <table class="table table-bordered table-hover">
            <thead>
                <tr>
                    <th>Name</th>
                    <th>Email</th>
                    <th>Age</th>
                    <th>Course</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <% for(int i=0; i<list.size(); i++) { 
                       bean.studentBean s = list.get(i);
                %>
                <tr>
                    <td><%= s.getName() %></td>
                    <td><%= s.getEmail() %></td>
                    <td><%= s.getAge() %></td>
                    <td><%= s.getCourse() %></td>
                    <td>
                        <a href="updateStudentServlet?id=<%= s.getId()%>" class="btn btn-update btn-sm">Update</a>
                        <a href="deleteStudentServlet?id=<%= s.getId() %>" class="btn btn-delete btn-sm" 
                           onclick="return confirm('Are you sure you want to delete this student?');">Delete</a>
                    </td>
                </tr>
                <% } %>
            </tbody>
        </table>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
