package controller;

import java.io.IOException;
import java.util.ArrayList;

import bean.studentBean;
import dao.StudentDao;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import utils.StringUtils;

public class updateStudentServletA extends HttpServlet{
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		// TODO Auto-generated method stub
		HttpSession session2 = req.getSession(false);
	    if (session2 == null || session2.getAttribute("username") == null) {
	        resp.sendRedirect("login.jsp");
	    }
		String name=req.getParameter("name");
		String Sage=req.getParameter("age");
		String course=req.getParameter("course");
		String email=req.getParameter("email");
		String id=req.getParameter("id");
		studentBean bean2=(studentBean)req.getAttribute("bean");
		boolean flag=false;
		studentBean bean=new studentBean();
		if(!StringUtils.isValid(name))
		{
			flag=true;
			req.setAttribute("nameErr", "Please enter valid name");
		}else {
			bean.setName(name);
		}
		if(!StringUtils.isValid(email))
		{
			flag=true;
			req.setAttribute("emailErr", "Please enter valid email");
		}else {
			bean.setEmail(email);
		}
		if(!StringUtils.isValid(course))
		{
			flag=true;
			req.setAttribute("courseErr", "Please select valid course");
		}else {
			bean.setCourse(course);
		}
		if(!StringUtils.isValid(Sage))
		{
			flag=true;
			req.setAttribute("ageErr", "Please enter valid age");
		}else {
			int age=Integer.parseInt(Sage);
			bean.setAge(age);
		}
		req.setAttribute("s", bean);
		if(flag)
		{
			RequestDispatcher rd=req.getRequestDispatcher("edit-student.jsp");
			rd.forward(req, resp);
		}else {
			StudentDao dao=new StudentDao();
			int ra=dao.updateStudent(bean, Integer.parseInt(req.getParameter("id")));
			req.setAttribute("dao",dao);
			req.setAttribute("by", 1);
			req.setAttribute("order", 1);
			if(ra>0)
			{
				req.getRequestDispatcher("view-students.jsp").forward(req, resp);
			}else {
				req.getRequestDispatcher("edit-student.jsp").forward(req, resp);
			}
		}
	}
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(req, resp);
	}
}
