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
<title>Student Management - Home</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.0.1/css/all.min.css" integrity="sha512-2SwdPD6INVrV/lHTZbO2nodKhrnDdJK9/kg2XD1r9uGqPo1cUbujc+IYdlYdEErWNu69gVcYgdxlmVmzTWnetw==" crossorigin="anonymous" referrerpolicy="no-referrer" />
<style>
    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: linear-gradient(135deg, #6c63ff, #00c9ff);
        height: 100vh;
        display: flex;
        align-items: center;
        justify-content: center;
        margin: 0;
    }

    .container {
        text-align: center;
        color: white;
    }

    h1 {
        margin-bottom: 40px;
        font-weight: bold;
        font-size: 3rem;
        position: relative;
        display: inline-block;
        background: linear-gradient(90deg, #fff, #fff);
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
        transition: color 0.3s ease;
    }

    h1::before {
        content: attr(data-text);
        position: absolute;
        top: 0;
        left: 0;
        width: 100%;
        height: 100%;
        background: radial-gradient(
            circle at var(--x, 50%) var(--y, 50%), 
            #00e1ff, #0099ff, #0044cc
        );
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
        opacity: 0;
        transition: opacity 0.2s ease;
    }

    h1:hover::before {
        opacity: 1;
    }

    .menu {
        display: grid;
        grid-template-columns: repeat(2, 200px);
        gap: 25px;
        justify-content: center;
    }

    .menu a {
        display: block;
        padding: 20px;
        border-radius: 15px;
        background: white;
        color: #333;
        font-size: 18px;
        font-weight: 600;
        text-decoration: none;
        box-shadow: 0 8px 20px rgba(0,0,0,0.2);
        transition: all 0.3s ease;
    }

    .menu a:hover {
        transform: translateY(-5px) scale(1.05);
        background: #6c63ff;
        color: white;
        box-shadow: 0 12px 25px rgba(0,0,0,0.3);
    }

    /* Navbar fix */
    .navbar {
        position: absolute;
        top: 0;
        width: 100%;
        background: rgba(0, 0, 0, 0.2);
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

    <!-- Main Content -->
    <div class="container">
        <h1 id="fancyTitle" data-text="Royal Student Portal">Royal Student Portal</h1>
        <div class="menu">
            <a href="add-student.jsp">Add Student</a>
            <a href="view-students-index">View Students</a>
            <a href="sortStudent.jsp">Sort Students</a>
            <a href="view_search_students.jsp">Search Students</a>
        </div>
    </div>

<script>
    const title = document.getElementById("fancyTitle");
    title.addEventListener("mousemove", (e) => {
        const rect = title.getBoundingClientRect();
        const x = ((e.clientX - rect.left) / rect.width) * 100;
        const y = ((e.clientY - rect.top) / rect.height) * 100;
        title.style.setProperty("--x", x + "%");
        title.style.setProperty("--y", y + "%");
    });
</script>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
