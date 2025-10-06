package controller;

import java.io.IOException;
import java.util.ArrayList;

import bean.studentBean;
import dao.StudentDao;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

public class view_students_index extends HttpServlet{
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		// TODO Auto-generated method stub
		HttpSession session2 = req.getSession(false);
	    if (session2 == null || session2.getAttribute("username") == null) {
	        req.getRequestDispatcher("login.jsp").forward(req, resp);
	    }
		StudentDao dao=new StudentDao();
		ArrayList<studentBean> list=dao.getAllRecords(1,1);
		req.setAttribute("list", list);
		req.setAttribute("by",1);
		req.setAttribute("order",1);
		req.getRequestDispatcher("view-students.jsp").forward(req, resp);
	}
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(req, resp);
	}
}
