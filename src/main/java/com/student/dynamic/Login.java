package com.student.dynamic;

import java.io.IOException;
import java.io.PrintWriter;

import com.studentDAO.StudentDAOImp;
import com.studentDAO.StudentDAO;
import com.studentDTO.Student;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/login")
public class Login extends HttpServlet{
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse res)throws IOException, ServletException{
		Student s=null;
		HttpSession session=req.getSession(true);
		StudentDAO st=new StudentDAOImp();
		PrintWriter out=res.getWriter();
		//String email=req.getParameter("email");
		//String password=req.getParameter("password");
		s=st.getStudent(req.getParameter("email"), req.getParameter("password"));
		if (s!=null) {
			//req.setAttribute("student", s);
			session.setAttribute("student", s);
			req.setAttribute("success", "login success");
			RequestDispatcher rd=req.getRequestDispatcher("Dashboard.jsp");
			rd.forward(req, res);
		}else {
			req.setAttribute("error", "failed to login");
			RequestDispatcher rd=req.getRequestDispatcher("login.jsp");
			rd.forward(req, res);
		}
	}

}
