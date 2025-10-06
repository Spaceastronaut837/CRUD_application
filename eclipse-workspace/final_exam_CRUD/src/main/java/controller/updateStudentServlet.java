package controller;

import java.io.IOException;

import bean.studentBean;
import dao.StudentDao;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

public class updateStudentServlet extends HttpServlet{
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		// TODO Auto-generated method stub
		HttpSession session2 = req.getSession(false);
	    if (session2 == null || session2.getAttribute("username") == null) {
	        resp.sendRedirect("login.jsp");
	    }
		int id=Integer.parseInt(req.getParameter("id"));
		StudentDao dao=new StudentDao();
		studentBean bean=dao.getStudentById(id);
		req.setAttribute("bean", bean);
		req.getRequestDispatcher("edit-student.jsp").forward(req, resp);
	}
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(req, resp);
	}
}