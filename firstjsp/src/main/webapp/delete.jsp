<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Connection"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	<%
	int id=(int)session.getAttribute("id");
	Class.forName("com.mysql.cj.jdbc.Driver");
	  String query="jdbc:mysql://localhost:3306/users?user=root&password=root";
	  Connection con=DriverManager.getConnection(query);
	  PreparedStatement pst=con.prepareStatement(" delete from user where id=?");
	  pst.setInt(1, id);
	  pst.executeUpdate();
	  response.sendRedirect("homepage.jsp");
	
	%>
</body>
</html>