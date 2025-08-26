<%@ page language="java" contentType="text/html; charset=UTF-8"
    import="java.sql.*,java.util.regex.*" %>
<%
String userName = null;
Cookie[] cookies = request.getCookies();
if(cookies != null){
    for(Cookie c : cookies){
        if(c.getName().equals("username")){
            userName = c.getValue();
            break;
        }
    }
  if(userName!=null){
      response.sendRedirect("Home.jsp");
      return; 
  }
}

    String jdbcURL = "jdbc:mysql://localhost:3306/java_intern_project";
    String dbUser = "root";
    String dbPassword = "yash98305";

    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        if(email.isEmpty()|| password.isEmpty()){
      	  session.setAttribute("toastMessage","Fill all required fields");
             session.setAttribute("toastType", "error");
         }else{
        
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection(jdbcURL, dbUser, dbPassword);
            
         
            String sql = "SELECT name FROM users WHERE email=? AND password=?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, email);
            pstmt.setString(2, password);
            rs = pstmt.executeQuery();
            
            if (rs.next()) {
                String username = rs.getString("name");
                Cookie userCookie = new Cookie("username", username);
                userCookie.setMaxAge(60*60);
                response.addCookie(userCookie);
                
                session.setAttribute("toastMessage", "Login successful! Welcome back.");
                session.setAttribute("toastType", "success");
                response.sendRedirect("Home.jsp");
                return;
            } else {
                session.setAttribute("toastMessage", "Invalid email or password.");
                session.setAttribute("toastType", "error");
                session.setAttribute("loginEmail", email);
                response.sendRedirect("Login.jsp");
                return;
            }
            
        } catch (Exception e) {
            session.setAttribute("toastMessage", e.getMessage());
            session.setAttribute("toastType", "error");
        } finally {
            if (rs != null) try { rs.close(); } catch (Exception ignored) {}
            if (pstmt != null) try { pstmt.close(); } catch (Exception ignored) {}
            if (conn != null) try { conn.close(); } catch (Exception ignored) {}
        }
    }}
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Login Page</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            scrollbar-width: none;
        }
    
        nav {
            background-color: #ffffff;
            box-shadow: 0 3px 6px rgba(0, 0, 0, 0.1);
            height: 60px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 0 30px;
            margin-bottom: 20px;
            position: sticky;
            top: 0;
            z-index: 100;
            margin: 10px;
        }
    
        .nav-logo {
            font-weight: bold;
            font-size: 1.3em;
            color: #007bff;
        }
    
        .nav-links {
            display: flex;
            gap: 20px;
        }
    
        .nav-links a {
            text-decoration: none;
            color: #333;
            font-weight: 500;
            padding: 6px 12px;
            transition: 0.3s;
        }
    
        .nav-links a:hover {
            background-color: #f0f0f0;
            border-radius: 4px;
        }
    
 .auth-section {
            display: flex;
           
        }
    
        .auth-section a {
            color: white;
            font-weight: 500;
            align-items: center;
            padding: 8px 15px;
            gap: 10px;
            border-radius: 6px;
            cursor: pointer;
            margin-left: 7px;
            text-decoration: none;
             background: <%= userName==null?"#4ad650":"#f83b3b"%>;
            box-shadow: rgba(50, 50, 93, 0.25) 0px 50px 100px -20px, rgba(0, 0, 0, 0.3) 0px 30px 60px -30px, rgba(10, 37, 64, 0.35) 0px -2px 6px 0px inset;
            
        }
    
        .auth-section a:hover {
            background-color: <%= userName==null?"#19d321":"red"%>;
        }
    
        .body {
            flex: 1;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
        }
    
        body {
            background: linear-gradient(to right, #a1c4fd, #c2e9fb);
            min-height: 100vh;
            display: flex;
            flex-direction: column;
    
        }
    
        .container {
            background-color: white;
            padding: 30px 40px;
            border-radius: 10px;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.2);
            width: 400px;
        }
    
        .container h1 {
            text-align: center;
            margin-bottom: 25px;
            color: #333;
        }
    
        .form-group {
            margin-bottom: 20px;
        }
        .form-group span{
color: red;        }
    
        .form-group label {
            display: block;
            margin-bottom: 6px;
            font-weight: bold;
            color: #555;
        }
    
        .form-group input[type="text"],
        .form-group input[type="password"] {
            width: 100%;
            padding: 10px;
            border-radius: 5px;
            border: 1px solid #ccc;
            outline: none;
        }
    
        .form-group input[type="radio"] {
            margin-right: 8px;
        }
    
        .form-group .radio-label {
            margin-right: 15px;
            color: #333;
        }
    
        .submit-btn {
            width: 100%;
            padding: 12px;
            background-color: #007bff;
            border: none;
            color: white;
            font-size: 16px;
            border-radius: 5px;
            cursor: pointer;
            transition: background 0.3s;
        }
    
        .submit-btn:hover {
            background-color: #0056b3;
        }
    
        .body {
    
            display: flex;
            justify-content: center;
            align-items: center;
            height: 89vh;
    
        }
    </style>
    <script src="https://cdn.jsdelivr.net/npm/toastify-js"></script>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/toastify-js/src/toastify.min.css">
    <script>
        function showToast(message, type) {
            Toastify({
                text: message,
                duration: 4000,
                close: true,
                gravity: "top",
                position: "right",
                stopOnFocus: true,
                style: {
                    background: type === "error" ? "red" : "green",
                    borderRadius: "8px",
                    padding: "12px 20px",
                    fontSize: "15px",
                    fontWeight: "500",
                    color: "white" 
                }
            }).showToast();
        }
        
    </script>
</head>
<body>
<%
    String toastMsg = (String) session.getAttribute("toastMessage");
    String toastType = (String) session.getAttribute("toastType");
    if (toastMsg != null) {
%>
    <script> showToast("<%= toastMsg %>", "<%= toastType %>"); </script>
<%
        session.removeAttribute("toastMessage");
        session.removeAttribute("toastType");
    }
    String loginEmail = (String) session.getAttribute("loginEmail");
%>

<nav>
    <div class="nav-logo">Logo</div>
    <div class="nav-links">
        <a href="Home.jsp">Home</a>
        <a href="AddStudent.jsp">Add Students</a>
        <a href="UpdateStudent.jsp">Update Students</a>
    </div>
    <div class="auth-section">
        <% if (userName != null) { %>
            <a href="Logout.jsp">Log Out</a>
        <% } else { %>
            <a href="Login.jsp">Login</a>
            <a href="Register.jsp">Register</a>
        <% } %>
    </div>
</nav>

<div class="body">
    <div class="container">
        <h1>Login</h1>
        <form action="Login.jsp" method="post">
            <div class="form-group">
                <label for="email">Email <span>*</span></label>
                <input type="text" id="email" name="email" placeholder="Enter your email" 
                       value="<%= loginEmail != null ? loginEmail : "" %>">
            </div>
            
            <div class="form-group">
                <label for="password">Password <span>*</span></label>
                <input type="password" id="password" name="password" placeholder="Enter your password" >
            </div>
            
            <button type="submit" class="submit-btn">Login</button>
        </form>
    </div>
</div>
<%
    // Remove the stored email from the session after it's used
    if (loginEmail != null) {
        session.removeAttribute("loginEmail");
    }
%>
</body>
</html>