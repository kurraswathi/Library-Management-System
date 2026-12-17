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
	<h1>hello</h1>
	<form action="addbook.jsp">
		Id: <input type="number" value="1" name="bid"> <br>
		Name: <input type="text" value="ramayanam" name="bname"> <br>
		Author: <input type="text" value="valmiki" name="author"> <br>
		Number: <input type="tel" value="1234567890" name="contact"> <br>
		<button>addbook</button>
	</form>
	<%
		String bid=request.getParameter("bid");
	String bname=request.getParameter("bname");
    String author=request.getParameter("author");
    String contact= request.getParameter("contact");
    if(bid!=null && contact!=null 	 ){
    	int cid=Integer.parseInt(bid);
    	long ccontact=Long.parseLong(contact);
    	
    	
    	session.setAttribute("bid", cid);
    	session.setAttribute("bname", bname);
	    session.setAttribute("author", author);
	    session.setAttribute("contact", ccontact);
	    
	    Class.forName("com.mysql.cj.jdbc.Driver");
		String url="jdbc:mysql://localhost:3306/users";
		String user="root";
		String pwd="root";
		
		Connection con=DriverManager.getConnection(url,user,pwd);
		
		String query="insert into book values (?,?,?,?)";
		PreparedStatement pst=con.prepareStatement(query);
		pst.setInt(1, cid);
		pst.setString(2, bname);
		pst.setString(3, author);
		pst.setLong(4, ccontact);
		pst.executeUpdate();
		System.out.println("book inserted succesfullyy");
		
		 response.sendRedirect("homepage.jsp");
    }
	%>
</body>
</html>