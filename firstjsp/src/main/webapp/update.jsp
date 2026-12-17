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
	  String name=request.getParameter("name");
	  String email=request.getParameter("email");
	   String password=request.getParameter("password");
	  long number= Long.parseLong(request.getParameter("number"));
	   int id=(int)session.getAttribute("id");
	  Class.forName("com.mysql.cj.jdbc.Driver");
 	  String query="jdbc:mysql://localhost:3306/users?user=root&password=root";
 	  Connection con=DriverManager.getConnection(query);
 	  PreparedStatement pst=con.prepareStatement("update user set name=? , email=?,password=?,number=? where id=?");
 	 
	  pst.setString(1, name);
	  pst.setString(2, email);
	  pst.setString(3, password);
	  pst.setLong(4, number);
	  pst.setInt(5, id);
	  pst.executeUpdate();
	  response.sendRedirect("homepage.jsp");
	%>
</body>
</html>