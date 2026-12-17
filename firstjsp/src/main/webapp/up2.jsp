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
		String bid=request.getParameter("bid");
		String bname=request.getParameter("bname");
		String author=request.getParameter("author");
		String contact=request.getParameter("contact");
		
		if(bid!=null){
			int cid=Integer.parseInt(bid);
			long ccontact=Long.parseLong(contact);
		Class.forName("com.mysql.cj.jdbc.Driver");
		String url = "jdbc:mysql://localhost:3306/users";
		String user = "root";
		String pwd = "root";
		Connection con = DriverManager.getConnection(url, user, pwd);
		String query="update book set bname=?,author=?,contact=? where bid=?";
		PreparedStatement pst=con.prepareStatement(query);
	    pst.setString(1, bname);
	    pst.setString(2, author);
	    pst.setLong(3, ccontact);
		pst.setInt(4, cid);
		pst.executeUpdate();
		
		response.sendRedirect("displayall.jsp"); 
		
		}
    %>
    
    </body>
    </html>