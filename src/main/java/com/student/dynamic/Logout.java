package com.student.dynamic;

import java.io.IOException;
import java.io.PrintWriter;

import com.studentDTO.Student;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
@WebServlet("/logout")
public class Logout extends HttpServlet{

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
		HttpSession session = req.getSession(false);
		PrintWriter out=res.getWriter();
		Student s = (Student) session.getAttribute("student");		
		if(s !=null) {
			req.setAttribute("success", "GoodBye " + s.getName() + " you have successfully logout");
			RequestDispatcher rd=req.getRequestDispatcher("login.jsp");
			rd.forward(req, res);
			session.invalidate();// use to destroy the session
		}
	}
	
}
