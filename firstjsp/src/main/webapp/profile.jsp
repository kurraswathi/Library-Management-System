<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Connection"%>
<%@page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
      <% 
 
        int id=(int) session.getAttribute("id");
      %>
       <%
          Class.forName("com.mysql.cj.jdbc.Driver");
       	  String query="jdbc:mysql://localhost:3306/users?user=root&password=root";
       	  Connection con=DriverManager.getConnection(query);
       	  PreparedStatement pst=con.prepareStatement("select * from user where id=?");
       	  pst.setInt(1, id);
       	  ResultSet rs=pst.executeQuery();
       	  while(rs.next()){
       		  String name=rs.getString("name");
       		  String email=rs.getString("email");
       		  String password=rs.getString("password");
       		  Long number=rs.getLong("number");
       		  
       	 %>
       	   <a href="homepage.jsp"> <button>Home</button> </a> <br>
       	   <form action="update.jsp">
       	     <input type="hidden" value="<%=id%>" name="id"> <br>
       	    <input type="text" value="<%=name%>" name="name"> <br>
       	    <input type="email" value="<%=email%>" name="email"> <br>
       	    <input type="password" value="<%=password%>" name="password"> <br>
       	    <input type="tel" value="<%=number%>" name="number"> <br>
       	    <button>update</button>
       	   </form>
       	   <form action="delete.jsp">
       	     <input type="hidden" value="<%=id%>" name="id"> <br>
       	     
       	     <button>delete</button>
       	   </form>
       	   
       	 <%} %>
      
</body>
</html>