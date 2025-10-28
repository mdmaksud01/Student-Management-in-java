package com.student.dynamic;

import java.io.IOException;
import java.io.PrintWriter;

import com.studentDAO.StudentDAO;
import com.studentDAO.StudentDAOImp;
import com.studentDTO.Student;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
@WebServlet("/forgetPassword")
public class ForgetPassword extends HttpServlet{
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse res)throws IOException, ServletException {
		Student s=null;
		StudentDAO st=new StudentDAOImp();
		PrintWriter out=res.getWriter();
		s=st.getStudent(req.getParameter("email"));
		//s.setId(s.getId());
		if(req.getParameter("password").equals(req.getParameter("confirm"))) {
			if(s.getPassword().equals(req.getParameter("password"))) {
				req.setAttribute("used", "password already used");
				RequestDispatcher rd=req.getRequestDispatcher("forgetpassword.jsp");
				rd.forward(req, res);
			}
			else {
				s.setPassword(req.getParameter("password"));
				if(st.updateStudent(s)) {
					req.setAttribute("success", "password changed successfully");
					RequestDispatcher rd=req.getRequestDispatcher("login.jsp");
					rd.forward(req, res);
				}else{
					req.setAttribute("error", "something went wrong");
					RequestDispatcher rd=req.getRequestDispatcher("forgetpassword.jsp");
					rd.forward(req, res);
				}
			
			}
		}else {
			req.setAttribute("failed", "password mismatch");
			RequestDispatcher rd=req.getRequestDispatcher("forgetpassword.jsp");
			rd.forward(req, res);
		}
	}
}
