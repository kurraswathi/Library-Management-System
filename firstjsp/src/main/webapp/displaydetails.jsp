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
		 String id=request.getParameter("bid");
		if(id!=null){
			int cid=Integer.parseInt(id);
			 
		Class.forName("com.mysql.cj.jdbc.Driver");
		
		String url = "jdbc:mysql://localhost:3306/users";
	    String user = "root";
	    String psw = "root";
	    Connection connection = DriverManager.getConnection(url,user,psw);
	    String Query="SELECT * FROM book WHERE bid=?";
	    PreparedStatement preparedStatement=connection.prepareStatement(Query);
	    preparedStatement .setInt(1, cid);
	    
	    ResultSet rs=preparedStatement.executeQuery();
	    if(rs.next()){
	    	 int bid=rs.getInt("bid");
	    	 String bname=rs.getString("bname");
	    	 String author=rs.getString("author") ;
	    	 long contact= rs.getLong("contact");
	    	 
	    	%>
	    	<h2>book details</h2> 
	    	<a href="homepage.jsp"> <button>home</button> </a> <br>
	    	Id: <input type="number" value="<%= bid%>" name="bid"> <br>
	    	Name:<input type="text" value="<%= bname%>" name="bname"> <br>
	    	Author:<input type="text" value="<%= author%>" name="author"><br>
	    	Contact:<input type="tel" value="<%= contact%>" name="contact"><br>
	    	
	   <% }}
		%>
</body>
</html>