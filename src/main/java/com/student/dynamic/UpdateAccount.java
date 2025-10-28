package com.student.dynamic;

import com.studentDAO.StudentDAOImp;
import com.studentDTO.Student;

import java.io.IOException;

import com.studentDAO.StudentDAO;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/updateaccount")
public class UpdateAccount extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
		StudentDAO st=new StudentDAOImp();
		HttpSession session=req.getSession(false);
		Student s = (Student) session.getAttribute("student");
		if(s!=null) {
			s.setName(req.getParameter("name"));
			s.setPhone(Long.parseLong(req.getParameter("phone")));
			s.setEmail(req.getParameter("email"));
			s.setBranch(req.getParameter("branch"));
			s.setLoc(req.getParameter("loc"));
			if (st.UpdateStudentD(s)) {
				
				req.setAttribute("success","account upate successfully");
				RequestDispatcher rd=req.getRequestDispatcher("Dashboard.jsp");
				rd.forward(req, res);
			}
			else {
				req.setAttribute("failed","account not updated successfully");
				RequestDispatcher rd=req.getRequestDispatcher("Dashboard.jsp");
				rd.forward(req, res);
			}
		}
	}
	
}
