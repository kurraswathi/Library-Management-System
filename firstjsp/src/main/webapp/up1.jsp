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
		 int id=Integer.parseInt(request.getParameter("bid"));
		  Class.forName("com.mysql.cj.jdbc.Driver");
		  String url="jdbc:mysql://localhost:3306/users?user=root&password=root";
		  Connection con=DriverManager.getConnection(url);
		  PreparedStatement preparedStatement=con.prepareStatement("select * from book where bid=?");
		  preparedStatement.setInt(1, id);
		  ResultSet rs=preparedStatement.executeQuery();
		  while(rs.next()){
		  %>
		  <form action="up2.jsp">
		Id: <input type="number" value="<%=rs.getInt("bid") %>" name="bid"> <br>
		Name: <input type="text" value="<%=rs.getString("bname") %>" name="bname"> <br>
		Author: <input type="text" value="<%=rs.getString("author") %>" name="author"> <br>
		Number: <input type="tel" value="<%=rs.getLong("contact") %>" name="contact"> <br>
		<button>updatebook</button>
		</form>
		<%}%>
		 
</body>
</html>