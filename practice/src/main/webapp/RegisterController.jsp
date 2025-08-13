<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

<%
String name =  request.getParameter("name");
String email =  request.getParameter("email");
String password =  request.getParameter("password");
String role =  request.getParameter("role");
try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/userdb" , "root" , "yash98305");
  
    PreparedStatement pst = conn.prepareStatement("INSERT INTO users (name, email, password, role) VALUES (?, ?, ?, ?)");

    pst.setString(1, name);
    pst.setString(2, email);
    pst.setString(3, password);
    pst.setString(4, role);

    int rowsInserted = pst.executeUpdate();

    if (rowsInserted > 0) {
      
        response.sendRedirect("Login.jsp");
    } else {
        out.println("<h3 style='color:red;'>Registration failed. Try again.</h3>");
    }

    pst.close();
    conn.close();

} catch (Exception e) {
    out.println("<h3 style='color:red;'>Error: " + e.getMessage() + "</h3>");
}
%>
</body>
</html>