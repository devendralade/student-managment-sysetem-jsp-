<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
	
	<%@ page import="com.dev.model.Student" %>
	<%@ page import="com.dev.dao.StudentDao" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Delete Student </title>


</head>
<body>

<jsp:useBean id="s" class="com.dev.model.Student"></jsp:useBean>
<jsp:setProperty property="*" name="s"/>

<%
StudentDao.deleteStudent(s);
response.sendRedirect("viewusers.jsp");

%>

</body>
</html>