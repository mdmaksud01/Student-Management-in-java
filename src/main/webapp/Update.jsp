<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.studentDTO.Student" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Student Registration</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<style>
    .card{
        width: 50%;
        margin-left: 25%;
    }
    form{
        width: 100%;
    }
</style>
<body class="bg-light">
<%
Student s=(Student) session.getAttribute("student");
if (s!= null) {
%>

<div class="container mt-5">
    <div class="card shadow-lg border-0 rounded-4">
        <div class="card-header bg-primary text-white text-center fs-4 fw-bold">
            Update Details 
        </div>
        <div class="card-body p-4">
            <form action="updateaccount" method="post">
            	<div class="mb-3">
                    <label class="form-label">Id</label>
                    <input type="text" name="id" class="form-control" value="<%= s.getId() %>"  readonly>
                </div>
            	
            	<div class="mb-3">
                    <label class="form-label">Name</label>
                    <input type="text" name="name" class="form-control" value="<%= s.getName() %>" required>
                </div>

                <div class="mb-3">
                    <label class="form-label">Number</label>
                    <input type="tel" name="phone" class="form-control" value="<%= s.getPhone() %>" required>
                </div>

                <div class="mb-3">
                    <label class="form-label">Email</label>
                    <input type="email" name="email" class="form-control" value="<%= s.getEmail() %>" required>
                </div>

                <div class="mb-3">
                    <label class="form-label">Branch</label>
                    <input type="text" name="branch" class="form-control" value="<%= s.getBranch() %>" required>
                </div>

                <div class="mb-3">
                    <label class="form-label">Location</label>
                    <input type="text" name="loc" class="form-control" value="<%= s.getLoc() %>" required>
                </div>

                <!-- Button Row -->
                <div class="row mt-4">
                    <div class="col text-start">
                        <a href="Dashboard.jsp" class="btn btn-secondary">Back</a>
                    </div>
                    <div class="col text-end">
                        <button type="submit" class="btn btn-success px-5">Submit</button>
                    </div>
                </div>

            </form>
        </div>
    </div>
</div>

<%} else {
	request.setAttribute("error" ,"session expired");
	RequestDispatcher rd=request.getRequestDispatcher("login.jsp");
	rd.forward(request, response);
}
%>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
