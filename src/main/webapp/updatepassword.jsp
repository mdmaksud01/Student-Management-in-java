<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="com.studentDTO.Student"%>
<!DOCTYPE html>
<html>

<head>
<meta charset="UTF-8">
<title>Forget</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">
<style>
*, ::after, ::before {
	box-sizing: border-box;
}

body {
	background-image: linear-gradient(rgba(0, 0, 50, 0.8),
		rgba(0, 0, 50, 0.8)), url(WebContent/image/background.jpeg);
	margin: 0;
	height: 100vh;
	background-size: cover;
	background-position: center;
	background-repeat: no-repeat;
	color: #fff;
	font-family: monospace, serif;
	letter-spacing: 0.05em;
}

.heading {
	align-items: center;
	text-align: center;
	color: red;
}

form {
	text-align: center;
	width: 390px;
	padding: 15px 11px 24px;
	margin: 0 auto;
	background-color: li;
	box-shadow: 0 8px 16px pink;
	border: 2px solid transparent;
	border-radius: 15px;
	margin-top: 15%;
	position: fixed;
	margin-left: 38%;
}

label {
	color: aqua;
	display: inline-flexbox;
}

input {
	width: 210px;
	border-radius: 5px;
	margin-bottom: 10px;
	height: 30px;
}

button{
	text-align: center;
	background-color: #007BFF;
	margin-top: 10px;
	height: 35px;
	padding: 8px 12px;
	border: none;
	border-radius: 5px;
	color: white;
	font-size: 16px;
	cursor: pointer;
	transition: background 0.3s ease;
	margin-left: 2%;
	margin-bottom: -20px;
}
button a{
color: white;

}

input[type="submit"] {
	text-align: center;
	width: 120px;
	height: 35px;
	padding: 8px 12px;
	border: none;
	border-radius: 5px;
	background-color: #007BFF;
	color: white;
	font-size: 16px;
	cursor: pointer;
	transition: background 0.3s ease;
	margin-top: -200px;
	margin-left: 30%;
	margin-bottom: -20px;
}

input[type="submit"]:hover {
	background-color: white;
	color: black;
}

#name {
	margin-left: -4px;
}

.name {
	margin-left: 62px;
}

#phone {
	margin-left: -3px;
}

.phone {
	margin-left: 53px;
}

#email {
	margin-left: -3px;
}

.email {
	margin-left: 53px;
}

.branch {
	margin-left: 45px;
}

.location {
	margin-left: 25px;
}

.cpass {
	margin-left: 5px;
}

.pass {
	margin-left: 25px;
}

a {
	text-decoration: none;
}

input::placeholder {
	color: black;
}

#line {
	width: 95%;
	height: 4px;
	margin-left: 2.5%;
	margin-top: -8px;
	margin-bottom: 20px;
	background-color: #fff;
}
</style>
</head>

<body>
	<%
	if (request.getAttribute("failed") != null) {
		String failedMsg = (String) request.getAttribute("failed");
	%>
	<script>
    alert("<%=failedMsg.replace("\"", "\\\"")%>");
</script>
	<%
	}
	%>
	<%
	String usedMsg = (String) request.getAttribute("used");
	if (usedMsg != null && !usedMsg.isEmpty()) {
	%>
	<script>
        alert("<%=usedMsg.replace("\"", "\\\"")%>
		");
	</script>
	<%
	}
	%>

	<%
	Student s = (Student) session.getAttribute("student");
	if (s != null) {
	%>
	<form action="updatepass" method="post">
		<h1 class="heading">Forget Password</h1>
		<p id="line"></p>
		<label id="email">Email </label><input type="text" class="email "
			name="id" value=<%=s.getId()%> readonly><br> <label
			id="pass">Password </label><input class="pass" type="password"
			name="password" placeholder="enter your password"><br> <label
			id="cpass">C-password </label><input class="cpass" type="password"
			name="confirm" placeholder="enter your confirm password"><br>
		<button>
			<a href="Dashboard.jsp">Back</a>
		</button>
		<input type="submit" placeholder="signup">
	</form>
	<%
	} else {
	request.setAttribute("error", "session expired");
	RequestDispatcher rd = request.getRequestDispatcher("login.jsp");
	rd.forward(request, response);
	}
	%>
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>

</html>