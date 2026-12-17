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

		<a href="homepage.jsp"><button>home</button> </a> <br>
		<form action="removebook.jsp">
		  <input type="number" value="1" name="bid"> <br>
		   <button>delete</button>
		</form>
		<%
		String id= request.getParameter("bid"); 
		 if(id!=null){
			 int bid=Integer.parseInt(id);
	    Class.forName("com.mysql.cj.jdbc.Driver");
	    String url="jdbc:mysql://localhost:3306/users?user=root&password=root";
	    Connection con=DriverManager.getConnection(url);
	    PreparedStatement pst=con.prepareStatement("delete from book where bid=?");
	    pst.setInt(1, bid);
	   int rows= pst.executeUpdate();
	   if(rows>0){
	    response.sendRedirect("displayall.jsp");
		 }
	   else{
		   %>
		   <p>plz enter valid id</p>
	   <%} 
	
		  
	  
	  
	     
	  } %>
	 
</body>
</html>