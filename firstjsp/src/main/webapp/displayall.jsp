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
<style>
   table{  
      height: 400px;
      width: 500px;
   }

</style>
</head>
<body>
	  <h1 >All Books</h1>
	  <table border="2px solid">
	    <tr>
	       <th>bid</th>
	       <th>bname</th>
	       <th>author</th>
	       <th>contact</th>
	       <th>operations</th> 
	    </tr>  
	    
	    <%
	        
	       
	  	 
			Class.forName("com.mysql.cj.jdbc.Driver");
			
			String url = "jdbc:mysql://localhost:3306/users";
		    String user = "root";
		    String psw = "root";
		    Connection connection = DriverManager.getConnection(url,user,psw);
		    String Query="SELECT * FROM book";
		    PreparedStatement preparedStatement=connection.prepareStatement(Query);
		    ResultSet rs=preparedStatement.executeQuery();
	        while(rs.next()){
	        	int id=rs.getInt("bid");
	        	%>
	        	<tr>
	        	  <td><%= id %></td>
	        	  <td><%=rs.getString("bname")%></td>
	        	   <td><%=rs.getString("author") %></td>
	        	   <td><%=rs.getLong("contact") %></td>
	        	   <td><a href="removebook.jsp?bid=<%=id%>"><button>delete</button> </a></td>
	        	  <td> <a href="up1.jsp?bid=<%= id %>"><button>update</button> </a></td>
	        	
	        	</tr>
	       <% }
	    %>
	  </table>
</body>
</html>