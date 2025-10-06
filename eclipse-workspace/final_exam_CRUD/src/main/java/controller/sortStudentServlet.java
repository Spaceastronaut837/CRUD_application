package controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

public class sortStudentServlet extends HttpServlet{
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		// TODO Auto-generated method stub
		HttpSession session2 = req.getSession(false);
	    if (session2 == null || session2.getAttribute("username") == null) {
	        resp.sendRedirect("login.jsp");
	    }
		String col=(String) req.getParameter("col");
		String order=(String)req.getParameter("order");
		int by=0;
		int order2=0;
		if(col.equals("name"))
		{
			by=2;
		}else if(col.equals("age"))
		{
			by=3;
		}else if(col.equals("course"))
		{
			by=4;
		}else if(col.equals("email"))
		{
			by=5;
		}else {
			req.getRequestDispatcher("sortStudent.jsp").forward(req, resp);
		}
		if(order.equals("asc"))
		{
			order2=1;
		}else if(order.equals("desc")){
			order2=0;
		}else {
			req.getRequestDispatcher("sortStudent.jsp").forward(req, resp);
		}
		req.setAttribute("by", by);
		req.setAttribute("order", order2);
		req.getRequestDispatcher("view-students.jsp").forward(req, resp);
	}
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(req, resp);
	}
}
