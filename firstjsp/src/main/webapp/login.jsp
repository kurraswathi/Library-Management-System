<%@page import="java.sql.ResultSet"%>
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
		String error=(String)session.getAttribute("error");
	%>
	  <form action="login.jsp" method="get">
	  	Email:<input type="email" value="ram@gmail.com" name="email"> <br>
	  	<%
	  	  if(error!=null && error.equals("wrong email")){
	     %>
	  	<%=error %>
	  	<%
	  		session.removeAttribute("error");
	  	
	  	  }
	  	%>
	  	
	    <br> 	Password:<input type="password" value="ram123" name="password"> <br>
	  	<%
	  	  if(error!=null && error.equals("wrong password")){
	     %>
	     <%=error %>
	     	<%
	  		session.removeAttribute("error");
	  	
	  	  }
	  	%> <br>

	  	<button>login</button>
	  </form>
	 <%
	 	String email=request.getParameter("email");
	    
	 	String password=request.getParameter("password");
	 	if(email!=null && password!=null){
	 	Class.forName("com.mysql.cj.jdbc.Driver");
	    String query="jdbc:mysql://localhost:3306/users";
	    String user="Your_username";
	    String dbpassword="your_password";
	    Connection connection=DriverManager.getConnection(query,user,dbpassword);
	    String sql="select * from user where email=?";
	    PreparedStatement preparedStatement=connection.prepareStatement(sql);
	    preparedStatement.setString(1, email);
	    
	     ResultSet rs=preparedStatement.executeQuery();
	     if(rs.next()){
	    	 String userpassword=rs.getString("password");
	    	 if(password.equals(userpassword)){
	    		 session.setAttribute("email", email);
	    		 session.setAttribute("password", password);
	    		 String name=rs.getString("name");
	    		 session.setAttribute("name",name);
	    		 session.setAttribute("id", rs.getInt("id"));
	    		 session.setAttribute("number", rs.getLong("number"));
	    		 response.sendRedirect("homepage.jsp");
	    	 }
	    	 else{
	    		 session.setAttribute("error",  "wrong password");
	    		 response.sendRedirect("login.jsp");
	    	 }
	     }else{
	    	 
	    	 session.setAttribute("error",  "wrong email");
    		 response.sendRedirect("login.jsp");
	     }
	 	}
	 %>
	
</body>
</html>