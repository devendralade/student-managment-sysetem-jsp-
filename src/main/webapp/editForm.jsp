<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="com.dev.dao.StudentDao,com.dev.model.Student"%>

<%
int id = Integer.parseInt(request.getParameter("id"));
Student s = StudentDao.getRecordById(id);
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Student</title>

<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap@4.4.1/dist/css/bootstrap.min.css">

</head>

<body class="bg-light">

	<div class="container mt-5">

		<h2 class="text-center mb-4">Edit Student</h2>

		<!-- Navigation -->
		<div class="text-center mb-3">
			<a href="StudentForm.html" class="btn btn-primary">Add New
				Student</a> <a href="viewusers.jsp" class="btn btn-success">View All
				Students</a>
		</div>

		<form action="editStudent.jsp" method="post"
			class="border p-4 bg-white">

			<!-- Hidden ID -->
			<input type="hidden" name="id" value="<%=s.getId()%>">

			<!-- Name -->
			<div class="form-group">
				<label>Name</label> <input type="text" name="name"
					class="form-control" value="<%=s.getName()%>" required>
			</div>

			<!-- Email -->
			<div class="form-group">
				<label>Email</label> <input type="email" name="email"
					class="form-control" value="<%=s.getEmail()%>" required>
			</div>

			<!-- Gender -->
			<div class="form-group">
				<label>Gender</label><br> <input type="radio" name="gender"
					value="Male" <%=s.getGender().equals("Male") ? "checked" : ""%>>
				Male <input type="radio" name="gender" value="Female"
					<%=s.getGender().equals("Female") ? "checked" : ""%>>
				Female <input type="radio" name="gender" value="Other"
					<%=s.getGender().equals("Other") ? "checked" : ""%>>
				Other
			</div>

			<!-- Country -->
			<div class="form-group">
				<label>Country</label> <select name="country" class="form-control">

					<option <%=s.getCountry().equals("India") ? "selected" : ""%>>India</option>
					<option <%=s.getCountry().equals("USA") ? "selected" : ""%>>USA</option>
					<option <%=s.getCountry().equals("UK") ? "selected" : ""%>>UK</option>
					<option <%=s.getCountry().equals("Canada") ? "selected" : ""%>>Canada</option>

				</select>
			</div>

			<!-- Update Button -->
			<div class="text-center">
				<button type="submit" class="btn btn-warning">Update
					Student</button>
			</div>

		</form>

	</div>

</body>
</html>

