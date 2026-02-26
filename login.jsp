<%@ page import="java.sql.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>login</title>
</head>
<body>
<%
String uid = request.getParameter("uid");
String pwd = request.getParameter("pwd");
Class.forName("com.mysql.jdbc.Driver");
java.sql.Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/library", "root", "system");
// Use a prepared statement with parameterized query to prevent SQL injection
PreparedStatement stmt = con.prepareStatement("select * from login where uid=? and pwd=?");
stmt.setString(1, uid);
stmt.setString(2, pwd);
ResultSet rs = stmt.executeQuery();
if (rs.next()) {
	// User is authenticated
	String welcomeMsg = "Welcome " + rs.getString("fname");
	out.println("<h1>" + welcomeMsg + "</h1>");
	out.println("<h1>Login Successfull <a href=lib.html>click here</a></h1>");
} 
else {
	// User is not authenticated
	out.println("<h1>Invalid password or username.</h1>");
}
stmt.close();
con.close();
%>
</body>
</html>