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
		 String name=(String) session.getAttribute("name"); 
		%>
		
		   <h3>hello  <%=name %></h3>
		   <form action="homepage.jsp" > </form>
	        <a href="profile.jsp">profile</a>
		    <a href="logout.jsp" ><button style="margin-left:25px">Logout</button></a> <br><br>
		  
		    <a href="addbook.jsp"><button type="button">Add book</button></a> <br><br> 
		  <a href="removebook.jsp"><button>Remove Book by Id</button> </a><br><br> 
		    <a href="updatebook.jsp"><button>Update Book by Id</button></a> <br><br> 
		    <a href="displaybyid.jsp"><button>Display Book by Id</button></a> <br><br> 
		     <a href="displayall.jsp"><button>Display all Books</button></a>
</body>
</html>