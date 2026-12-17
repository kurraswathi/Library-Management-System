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
	 <form action="signup.jsp" method="get">
	 	Id:<input type="number" value="1" name="id"><br>
	 	Name:<input type="text" value="ram" name="name"><br>
	  	Email:<input type="email" value="ram@gmail.com" name="email"><br>
	  	Password:<input type="password" value="ram123" name="password"><br>
	  	Number:<input type="tel" value="1234509876" name="number"><br>
	  	<button>signup</button>
	  </form>
	  
	  <% 
	      String id=request.getParameter("id");
	     String name=request.getParameter("name");
	     String email=request.getParameter("email");
	     String password=request.getParameter("password");
	     String number=request.getParameter("number");
	  
	     
	     if(id!=null && name!=null && email!=null && password!=null && number!=null){
	     int cid= Integer.parseInt(request.getParameter("id"));
	      
	     long cnumber= Long.parseLong(request.getParameter("number"));
	  
	  	Class.forName("com.mysql.cj.jdbc.Driver");
	    String query="jdbc:mysql://localhost:3306/users";
	    String user="your_username";
	    String dbpassword="your_password";
	    Connection connection=DriverManager.getConnection(query,user,dbpassword);
	    String sql="insert into user  values(?,?,?,?,?)";
	    PreparedStatement preparedStatement=connection.prepareStatement(sql);
	    preparedStatement.setInt(1, cid);
	    preparedStatement.setString(2, name);
	    preparedStatement.setString(3, email);
	    preparedStatement.setString(4, password);
	    preparedStatement.setLong(5, cnumber);
	    
	    preparedStatement.executeUpdate();
	     response.sendRedirect("login.jsp");
	  
	     }
	  %>
</body>
</html>