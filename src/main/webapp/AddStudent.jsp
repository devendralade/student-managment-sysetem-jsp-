<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="com.dev.dao.StudentDao" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add user Form</title>
</head>
<body>


	<jsp:useBean id="std" class="com.dev.model.Student"></jsp:useBean>

	<jsp:setProperty property="*" name="std" />

	<%
	int n = StudentDao.inserRecord(std);
	if (n > 0) {
		response.sendRedirect("AddStudent-sucess.jsp");
	} else {
		response.sendRedirect("AddStudent-error.jsp");
	}
	%>
</body>
</html>