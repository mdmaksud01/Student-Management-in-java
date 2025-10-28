package com.student.dynamic;

import java.io.IOException;

import com.studentDAO.StudentDAOImp;
import com.studentDTO.Student;
import com.studentDAO.StudentDAO;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
@WebServlet("/updatepass")
public class updatepassword extends HttpServlet{

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
		HttpSession session=req.getSession(false);
		StudentDAO st=new StudentDAOImp();
		Student s = (Student) session.getAttribute("student");
		//s.setId(s.getId());
		if(req.getParameter("password").equals(req.getParameter("confirm"))) {
			if(s.getPassword().equals(req.getParameter("password"))) {
				req.setAttribute("used", "password already used");
				RequestDispatcher rd=req.getRequestDispatcher("updatepassword.jsp");
				rd.forward(req, res);
			}
			else {
				s.setPassword(req.getParameter("password"));
				if(st.updateStudent(s)) {
					req.setAttribute("success", "password changed successfully");
					RequestDispatcher rd=req.getRequestDispatcher("Dashboard.jsp");
					rd.forward(req, res);
				}else{
					req.setAttribute("error", "something went wrong");
					RequestDispatcher rd=req.getRequestDispatcher("Dashboard.jsp");
					rd.forward(req, res);
				}
			
			}
		}else {
			req.setAttribute("failed", "password mismatch");
			RequestDispatcher rd=req.getRequestDispatcher("updatepassword.jsp");
			rd.forward(req, res);
		}
	}
	
}
