package controller;

import java.io.IOException;
import java.util.ArrayList;

import dao.StudentDao;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

public class searchStudentServlet extends HttpServlet{
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		// TODO Auto-generated method stub
		HttpSession session2 = req.getSession(false);
	    if (session2 == null || session2.getAttribute("username") == null) {
	        resp.sendRedirect("login.jsp");
	    }
		String sbe=req.getParameter("SBE");
		String nameOrEmail=req.getParameter("sc");
		dao.StudentDao dao=new StudentDao();
		ArrayList<bean.studentBean> list=null;
		if(nameOrEmail.equals("name"))
		{
			list=dao.getByName(sbe);
		}else {
			list=dao.getByEmail(sbe);
		}
		req.setAttribute("list", list);
		req.getRequestDispatcher("view-student-search.jsp").forward(req, resp);
	}
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(req, resp);
	}
}
