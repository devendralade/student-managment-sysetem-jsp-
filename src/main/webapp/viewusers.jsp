<%@ page import="com.dev.dao.StudentDao"%>
<%@ page import="com.dev.model.Student"%>
<%@ page import="java.util.*"%>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<%
List<Student> list = StudentDao.getAllRecords();
request.setAttribute("studentList", list);
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Students</title>

<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap@4.4.1/dist/css/bootstrap.min.css">

</head>

<body class="bg-light">

	<div class="container mt-5">

		<h2 class="text-center mb-4">Student Records</h2>

		<!-- Navigation -->
		<div class="text-center mb-3">
			<a href="StudentForm.html" class="btn btn-primary">Add Student</a>
		</div>

		<table class="table table-bordered table-striped">

			<thead class="thead-dark">
				<tr>
					<th>ID</th>
					<th>Name</th>
					<th>Email</th>
					<th>Gender</th>
					<th>Country</th>
					<th>Action</th>
				</tr>
			</thead>

			<tbody>

				<c:forEach var="s" items="${studentList}">
					<tr>
						<td>${s.id}</td>
						<td>${s.name}</td>
						<td>${s.email}</td>
						<td>${s.gender}</td>
						<td>${s.country}</td>

						<td><a href="editStudent.jsp?id=${s.id}"
							class="btn btn-warning btn-sm">Edit</a> 
							<a href="deleteStudent.jsp?id=${s.id}" class="btn btn-danger btn-sm"
							onclick="return confirm('Are you sure you want to delete this record?');">
								Delete </a></td>
					</tr>
				</c:forEach>

			</tbody>

		</table>

	</div>

</body>
</html>