<%@page language="java" contentType="text/html; charset=UTF-8" 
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
    Connection conn = null;
    PreparedStatement pstmt = null;
    PreparedStatement checkEmailPstmt = null;
    ResultSet rs = null;

   

    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        
        session.setAttribute("registerName", name);
        session.setAttribute("registerEmail", email);

        Pattern namePattern = Pattern.compile("^[A-Za-z\\s]+$");
        Pattern emailPattern = Pattern.compile("^[^\\s@]+@[^\\s@]+\\.[^\\s@]+$");
        
       if(name.isEmpty() || email.isEmpty()|| password.isEmpty()){
    	  System.out.print("name : "+ name);
    	  session.setAttribute("toastMessage","Fill all required fields");
           session.setAttribute("toastType", "error");
       }else if (!namePattern.matcher(name).matches() || name.length() < 3) {
    	   System.out.print("1name : "+ name.isEmpty());
        	session.setAttribute("toastMessage","Name must be at least 3 characters and only letters allowed.");
            session.setAttribute("toastType", "error");
        } else if (!emailPattern.matcher(email).matches()) {
        	session.setAttribute("toastMessage","Please enter a valid email address.");
            session.setAttribute("toastType", "error");
        } else if (password.length()<6) {
        	session.setAttribute("toastMessage","Password must be at least 6 characters.");
            session.setAttribute("toastType", "error");
        } else {
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                conn = DriverManager.getConnection(jdbcURL, dbUser, dbPassword);
                
                // Check if email already exists
                String checkEmailSql = "SELECT email FROM users WHERE email = ?";
                checkEmailPstmt = conn.prepareStatement(checkEmailSql);
                checkEmailPstmt.setString(1, email);
                rs = checkEmailPstmt.executeQuery();

                if (rs.next()) {
                    session.setAttribute("toastMessage", "An account with this email already exists.");
                    session.setAttribute("toastType", "error");
                    response.sendRedirect("Register.jsp");
                    return;
                }
                
                String sql = "INSERT INTO users (name, email, password) VALUES (?, ?, ?)";
                pstmt = conn.prepareStatement(sql);
                pstmt.setString(1, name);
                pstmt.setString(2, email);
                pstmt.setString(3, password);

                int rows = pstmt.executeUpdate();
                if (rows > 0) {
                    session.setAttribute("toastMessage", "Registration successful! You can now log in.");
                    session.setAttribute("toastType", "success");
                    session.removeAttribute("registerName");
                    session.removeAttribute("registerEmail");
                    response.sendRedirect("Login.jsp");
                    return; 
                } else {
                	session.setAttribute("toastMessage","Registration failed!");
                    session.setAttribute("toastType", "error");
                }
            } catch (Exception e) {
            	session.setAttribute("toastMessage","Error: " + e.getMessage());
                session.setAttribute("toastType", "error");
            } finally {
                if (rs != null) try { rs.close(); } catch (Exception ignored) {}
                if (pstmt != null) try { pstmt.close(); } catch (Exception ignored) {}
                if (checkEmailPstmt != null) try { checkEmailPstmt.close(); } catch (Exception ignored) {}
                if (conn != null) try { conn.close(); } catch (Exception ignored) {}
            }
        }
        response.sendRedirect("Register.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Sign Up Page</title>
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
         .form-group span{
color: red;        }

    </style>
    <script src="https://cdn.jsdelivr.net/npm/toastify-js"></script>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/toastify-js/src/toastify.min.css">

    <script>
    function showToast(message, type) {
          let bgColor = "green"; 

          if (type === "error") {
              bgColor = "red";
          } else if (type === "success") {
              bgColor = "green";
          }
          
        Toastify({
            text: message,
            duration: 4000,
            close: true,
            gravity: "top",
            position: "right",
            stopOnFocus: true,
            style: {
            	 background: bgColor,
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
    String registerName = (String) session.getAttribute("registerName");
    String registerEmail = (String) session.getAttribute("registerEmail");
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
        <h1>Sign Up</h1>

        <form action="Register.jsp" method="post"> 
            <div class="form-group">
                <label for="name">Name <span>*</span></label>
                <input type="text" id="name" name="name" placeholder="Enter your name" 
                       value="<%= registerName != null ? registerName : "" %>">
            </div>

            <div class="form-group">
                <label for="email">Email <span>*</span></label>
                <input type="text" id="email" name="email" placeholder="Enter your email" 
                       value="<%= registerEmail != null ? registerEmail : "" %>">
            </div>

            <div class="form-group">
                <label for="password">Password <span>*</span></label>
                <input type="password" id="password" name="password" placeholder="Enter your password" >
            </div>

            <button type="submit" class="submit-btn">Register</button>
        </form>
    </div>
</div>
<%
    session.removeAttribute("registerName");
    session.removeAttribute("registerEmail");
%>
</body>
</html>