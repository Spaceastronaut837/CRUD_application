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
<title>Student Records</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">

<style>
    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: linear-gradient(135deg, #6a11cb, #2575fc);
        min-height: 100vh;
        margin: 0;
        padding-top: 90px; /* leave space for navbar */
        display: flex;
        justify-content: center;
        align-items: flex-start;
    }

    .navbar {
        position: fixed;
        top: 0;
        width: 100%;
        background: rgba(0,0,0,0.25);
        z-index: 1000;
        padding: 10px 20px;
    }

    .container {
        background: #fff;
        border-radius: 15px;
        padding: 30px;
        box-shadow: 0 10px 30px rgba(0,0,0,0.2);
        max-width: 1000px;
        width: 100%;
        animation: fadeIn 0.8s ease-in-out;
    }

    h1 {
        text-align: center;
        margin-bottom: 30px;
        font-weight: bold;
        color: #333;
    }

    table {
        border-radius: 10px;
        overflow: hidden;
    }

    thead {
        background: #2575fc;
        color: white;
    }

    tbody tr:hover {
        background: #f1f5ff;
        transform: scale(1.01);
        transition: all 0.2s ease;
    }

    .btn-update {
        background: #28a745;
        color: white;
        border-radius: 8px;
        padding: 6px 12px;
        text-decoration: none;
        margin-right: 5px;
    }

    .btn-update:hover {
        background: #218838;
        color: white;
    }

    .btn-delete {
        background: #dc3545;
        color: white;
        border-radius: 8px;
        padding: 6px 12px;
        text-decoration: none;
    }

    .btn-delete:hover {
        background: #b02a37;
        color: white;
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(20px); }
        to { opacity: 1; transform: translateY(0); }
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

<%
    ArrayList<bean.studentBean> list = (ArrayList<bean.studentBean>) request.getAttribute("list");
%>

<div class="container">
    <h1><i class="fa-solid fa-users"></i> Student Records</h1>
    <div class="table-responsive">
        <table class="table table-bordered table-hover align-middle text-center">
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
                <% if (list != null && !list.isEmpty()) { 
                       for(int i=0; i<list.size(); i++) { 
                           bean.studentBean s = list.get(i);
                %>
                <tr>
                    <td><%= s.getName() %></td>
                    <td><%= s.getEmail() %></td>
                    <td><%= s.getAge() %></td>
                    <td><%= s.getCourse() %></td>
                    <td>
                        <a href="updateStudentServlet?id=<%= s.getId()%>" class="btn btn-update btn-sm">
                            <i class="fa-solid fa-pen-to-square"></i> Update
                        </a>
                        <a href="deleteStudentServlet?id=<%= s.getId() %>" class="btn btn-delete btn-sm" 
                           onclick="return confirm('Are you sure you want to delete this student?');">
                           <i class="fa-solid fa-trash"></i> Delete
                        </a>
                    </td>
                </tr>
                <% } } else { %>
                <tr>
                    <td colspan="5" class="text-center text-muted">No student records found.</td>
                </tr>
                <% } %>
            </tbody>
        </table>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
