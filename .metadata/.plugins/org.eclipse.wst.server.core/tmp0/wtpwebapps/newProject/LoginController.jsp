<%@ page import="java.sql.*" %>
<%
 
    String email = request.getParameter("email");
    String password = request.getParameter("password");
   

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/userdb" , "root" , "yash98305");
      
        PreparedStatement pst = conn.prepareStatement("Select * from users where email = ? and  password = ?" );

      
        pst.setString(1, email);
        pst.setString(2, password);
      
        ResultSet rs = pst.executeQuery();

        if (rs.next()) {
        	 String name = rs.getString("name");

             response.sendRedirect("Home.jsp?name=" + java.net.URLEncoder.encode(name, "UTF-8"));
        } else {
            // Invalid credentials
            out.println("<h3 style='color:red;'>Invalid email or password.</h3>");
        }

        rs.close();
        pst.close();
        conn.close();

    } catch (Exception e) {
        out.println("<h3 style='color:red;'>Error: " + e.getMessage() + "</h3>");
    }
%>