package com.student.dynamic;

import java.io.IOException;
import java.util.List;

import com.studentDAO.StudentDAO;
import com.studentDAO.StudentDAOImp;
import com.studentDTO.Student;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;


@WebServlet("/ViewAll")
public class fetch extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        Student s = (Student) request.getSession().getAttribute("student");
        StudentDAO dao = new StudentDAOImp();
        List<Student> list = dao.getAllStudents();
        request.setAttribute("list", list);
        RequestDispatcher rd=request.getRequestDispatcher("Dashboard.jsp");
        rd.forward(request, response);
    }
}
