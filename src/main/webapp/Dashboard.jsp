<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="com.studentDTO.Student"%>
<%@ page import="java.util.*"%>
<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Document</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css"
	rel="stylesheet"
	integrity="sha384-rbsA2VBKQhggwzxH7pPCaAqO46MgnOM80zW1RWuH61DGLwZJEdK2Kadq2F9CUG65"
	crossorigin="anonymous">
</head>

<body>
	<%
	Student s = (Student) session.getAttribute("student");
	%>
	<%
	String successMsg = (String) request.getAttribute("success");
	if (successMsg != null && !successMsg.isEmpty()) {
	%>
	<script>
        alert("<%=successMsg.replace("\"", "\\\"")%>");
    </script>
	<%
	}
	%>
	<%
	if (request.getAttribute("failed") != null) {
		String failedMsg = (String) request.getAttribute("failed");
	%>
	<script>
    alert("<%=failedMsg.replace("\"", "\\\"")%>
		");
	</script>
	<%
	}
	%>
	<nav class="navbar navbar-expand-lg navbar-dark bg-primary">
		<a href="#" class="navbar-brand ms-3" >welcome <%=s.getName()%></a>
		<button class="navbar-toggler" type="button" data-bs-toggle="collapse"
			aria-controls="navbarNav" aria-expanded="false">
			<span class="navbar-toggler-icon"></span>
		</button>
		<div class="collapse navbar-collapse justify-content-end"
			id="navbarNav">
			<ul class="navbar-nav">
				<li class="nav-item active">
					<%
					if (s.getId() == 1) {
					%>
					<form action="ViewAll" method="get" style="display: inline;">
						<button type="submit" class="btn text-white">View All</button>
					</form> <%}%>
				</li>
				<li class="nav-item"><a class="nav-link text-white"
					href="Update.jsp">Update</a></li>
				<li class="nav-item"><a class="nav-link text-white"
					href="updatepassword.jsp">UpdatePassword</a></li>
				<li class="nav-item me-2">
					<form action="logout" method="get" style="display: inline;">
						<button type="submit" class="btn btn-danger mr-3">Logout</button>
					</form>
				</li>
			</ul>
		</div>
	</nav>

	<div class="table-container">
		<h3 class="text-center mb-4 mt-2 text-primary">User details</h3>
		<table class="table table-bordered table-hover border border-warning border-2"
			style="width: 99.4%; margin-left: 0.3%">
			<thead class="text-danger bg-info">
				<tr>
					<th>id</th>
					<th>name</th>
					<th>Phone</th>
					<th>Email</th>
					<th>Branch</th>
					<th>Location</th>
				</tr>
			</thead>
			<tbody class="bg-secondary text-white">
				<%
				List<Student> list = (List<Student>) request.getAttribute("list");
				if (list != null && !list.isEmpty()) {
					for (Student st : list) {
				%>
				<tr>
					<td><%=st.getId()%></td>
					<td><%=st.getName()%></td>
					<td><%=st.getPhone()%></td>
					<td><%=st.getEmail()%></td>
					<td><%=st.getBranch()%></td>
					<td><%=st.getLoc()%></td>
				</tr>
				<%
				}
				} else {
				%>
				<tr>
					<td><%=s.getId()%></td>
					<td><%=s.getName()%></td>
					<td><%=s.getPhone()%></td>
					<td><%=s.getEmail()%></td>
					<td><%=s.getBranch()%></td>
					<td><%=s.getLoc()%></td>
				</tr>
				<%
				}
				%>
			</tbody>
		</table>
	</div>
</body>

</html>