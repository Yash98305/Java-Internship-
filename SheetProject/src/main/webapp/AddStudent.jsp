<%@ page language="java" contentType="text/html; charset=UTF-8" import="java.sql.*, java.time.*, java.util.*, java.util.regex.*" %>
<%
    String userName = null;
    Cookie[] cookies = request.getCookies();
    if (cookies != null) {
        for (Cookie c : cookies) {
            if ("username".equals(c.getName())) {
                userName = c.getValue();
                break;
            }
        }
    }
    if (userName == null) {
        session.setAttribute("toastMessage", "Please log in to view this page.");
        session.setAttribute("toastType", "error");
        response.sendRedirect("Login.jsp");
        return;
    }

    String jdbcURL = "jdbc:mysql://localhost:3306/java_intern_project";
    String dbUser = "root";
    String dbPassword = "yash98305";

    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String fname = request.getParameter("fname");
        String lname = request.getParameter("lname");
        String email = request.getParameter("email");
        String dob = request.getParameter("dob");
        String gender = request.getParameter("gender");
        String doa = request.getParameter("doa");
        String sclass = request.getParameter("sclass");
        String city = request.getParameter("city");
        String statecode = request.getParameter("statecode");
        String country = request.getParameter("country");

        // Store submitted data in session to repopulate form on error
        session.setAttribute("tempFname", fname);
        session.setAttribute("tempLname", lname);
        session.setAttribute("tempEmail", email);
        session.setAttribute("tempDob", dob);
        session.setAttribute("tempGender", gender);
        session.setAttribute("tempDoa", doa);
        session.setAttribute("tempSclass", sclass);
        session.setAttribute("tempCity", city);
        session.setAttribute("tempStatecode", statecode);
        session.setAttribute("tempCountry", country);

        String errorMessage = null;

        // Basic validation
        if (fname == null || fname.trim().isEmpty() || email == null || email.trim().isEmpty() ||
            gender == null || gender.trim().isEmpty() || doa == null || doa.trim().isEmpty() || dob == null || dob.trim().isEmpty()) {
            errorMessage = "Please fill all required fields.";
        } else {
            // Regex for email validation
            Pattern emailPattern = Pattern.compile("^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,6}$");
            if (!emailPattern.matcher(email).matches()) {
                errorMessage = "Please enter a valid email address.";
            }

            // Age validation
            if (errorMessage == null) {
                try {
                    LocalDate birthDate = LocalDate.parse(dob);
                    if (Period.between(birthDate, LocalDate.now()).getYears() < 18) {
                        errorMessage = "Student must be at least 18 years old.";
                    }
                } catch (Exception e) {
                    errorMessage = "Invalid date format for Date of Birth.";
                }
            }
        }

        if (errorMessage == null) {
            Connection conn = null;
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                conn = DriverManager.getConnection(jdbcURL, dbUser, dbPassword);

              
                String checkEmail = "SELECT COUNT(*) FROM student WHERE Email = ?";
                try (PreparedStatement pstmt = conn.prepareStatement(checkEmail)) {
                    pstmt.setString(1, email);
                    try (ResultSet rs = pstmt.executeQuery()) {
                        if (rs.next() && rs.getInt(1) > 0) {
                            errorMessage = "Email already exists!";
                        }
                    }
                }
                
                if (errorMessage == null) {
                  
                    String sql = "INSERT INTO student (`First Name`, `Last Name`, Email, `Date of Birth`, Gender, `Date of Admission`, class, city, `State Code`, Country) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
                    try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
                        pstmt.setString(1, fname);
                        pstmt.setString(2, lname);
                        pstmt.setString(3, email);
                        pstmt.setString(4, dob);
                        pstmt.setString(5, gender);
                        pstmt.setString(6, doa);
                        pstmt.setString(7, sclass);
                        pstmt.setString(8, city);
                        pstmt.setString(9, statecode != null ? statecode.toUpperCase() : null);
                        pstmt.setString(10, country);
                        
                        int rows = pstmt.executeUpdate();
                        if (rows > 0) {
                            session.setAttribute("toastMessage", "Student Added Successfully");
                            session.setAttribute("toastType", "success");
                            // Clear temp data from session on success
                            session.removeAttribute("tempFname");
                            session.removeAttribute("tempLname");
                            session.removeAttribute("tempEmail");
                            session.removeAttribute("tempDob");
                            session.removeAttribute("tempGender");
                            session.removeAttribute("tempDoa");
                            session.removeAttribute("tempSclass");
                            session.removeAttribute("tempCity");
                            session.removeAttribute("tempStatecode");
                            session.removeAttribute("tempCountry");
                            
                            response.sendRedirect("AddStudent.jsp");
                            return;
                        } else {
                            errorMessage = "Registration failed!";
                        }
                    }
                }
            } catch (Exception e) {
                errorMessage = "Something went wrong: " + e.getMessage();
            } finally {
                if (conn != null) {
                    try { conn.close(); } catch (SQLException ignored) {}
                }
            }
        }
        
     
        if (errorMessage != null) {
            session.setAttribute("toastMessage", errorMessage);
            session.setAttribute("toastType", "error");
            response.sendRedirect("AddStudent.jsp");
        }
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Add Student Page</title>
    <style>
       
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
         scrollbar-width: none;    
    }
  body {
  background: linear-gradient(to right, #a1c4fd, #c2e9fb);
  min-height: 100vh;
  display: flex;
  flex-direction: column;

}
    nav {
        background-color: #ffffff;
        box-shadow: 0 3px 6px rgba(0,0,0,0.1);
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

    .container {
        background: #fff;
        padding: 40px 50px;
        border-radius: 12px;
        box-shadow: 0 8px 25px rgba(0,0,0,0.15);
        width: 100%;
        max-width: 900px;
        
    }

    .container h1 {
        text-align: center;
        margin-bottom: 30px;
        color: black;
        font-size: 28px;
    }

    form {
        display: grid;
        grid-template-columns: 1fr 1fr;
        gap: 20px 30px;
    }

    .form-group {
        display: flex;
        flex-direction: column;
    }

    .form-group label {
        margin-bottom: 6px;
        font-weight: 600;
        color: #555;
    }

    .form-group input,
    .form-group select {
        padding: 10px 12px;
        border-radius: 6px;
        border: 1px solid #ccc;
        outline: none;
        transition: border 0.2s ease;
    }

    .form-group input:focus,
    .form-group select:focus {
        border-color: #007bff;
        box-shadow: 0 0 4px rgba(0,123,255,0.3);
    }
.form-group span{
color :red;
}
    .submit-btn {
        grid-column: span 2;
        padding: 14px;
        background: #007bff;
        border: none;
        color: #fff;
        font-size: 17px;
        border-radius: 8px;
        cursor: pointer;
        transition: 0.3s;
    }

    .submit-btn:hover {
        background: #0056b3;
        transform: translateY(-2px);
    }

    @media (max-width: 768px) {
        form {
            grid-template-columns: 1fr;
        }
        .submit-btn {
            grid-column: span 1;
        }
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
                    color: "white"                }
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

    String tempFname = (String) session.getAttribute("tempFname");
    String tempLname = (String) session.getAttribute("tempLname");
    String tempEmail = (String) session.getAttribute("tempEmail");
    String tempDob = (String) session.getAttribute("tempDob");
    String tempGender = (String) session.getAttribute("tempGender");
    String tempDoa = (String) session.getAttribute("tempDoa");
    String tempSclass = (String) session.getAttribute("tempSclass");
    String tempCity = (String) session.getAttribute("tempCity");
    String tempStatecode = (String) session.getAttribute("tempStatecode");
    String tempCountry = (String) session.getAttribute("tempCountry");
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
        <h1>Add Student</h1>
         <form action="AddStudent.jsp" method="post">
        <div class="form-group">
            <label for="fname">First Name <span>*</span></label>
            <input type="text" id="fname" name="fname" maxlength="50" value="<%= tempFname != null ? tempFname : "" %>">
        </div>
        <div class="form-group">
            <label for="lname">Last Name</label>
            <input type="text" id="lname" name="lname" maxlength="50" value="<%= tempLname != null ? tempLname : "" %>">
        </div>
        <div class="form-group">
            <label for="email">Email <span>*</span></label>
            <input type="text" id="email" name="email" maxlength="100" value="<%= tempEmail != null ? tempEmail : "" %>">
        </div>
        <div class="form-group">
            <label for="dob">Date Of Birth <span>*</span></label>
            <input type="date" id="dob" name="dob" value="<%= tempDob != null ? tempDob : "" %>">
        </div>
        <div class="form-group">
            <label for="gender">Gender <span>*</span></label>
            <select id="gender" name="gender">
                <option value="" <%= tempGender == null || tempGender.isEmpty() ? "selected" : "" %>>--Select--</option>
                <option value="Male" <%= "Male".equals(tempGender) ? "selected" : "" %>>Male</option>
                <option value="Female" <%= "Female".equals(tempGender) ? "selected" : "" %>>Female</option>
            </select>
        </div>
        <div class="form-group">
            <label for="doa">Date of Admission <span>*</span></label>
            <input type="date" id="doa" name="doa" value="<%= tempDoa != null ? tempDoa : "" %>">
        </div>
        <div class="form-group">
            <label for="sclass">Class</label>
            <input type="text" id="sclass" name="sclass" maxlength="10" value="<%= tempSclass != null ? tempSclass : "" %>">
        </div>
        <div class="form-group">
            <label for="city">City</label>
            <input type="text" id="city" name="city" maxlength="50" value="<%= tempCity != null ? tempCity : "" %>">
        </div>
        <div class="form-group">
            <label for="statecode">State Code</label>
            <input type="text" id="statecode" name="statecode" maxlength="2" style="text-transform: uppercase;" value="<%= tempStatecode != null ? tempStatecode : "" %>">
        </div>
        <div class="form-group">
            <label for="country">Country</label>
            <input type="text" id="country" name="country" maxlength="50" value="<%= tempCountry != null ? tempCountry : "" %>">
        </div>
        <button type="submit" class="submit-btn">Register</button>
    </form>
    </div>
</div>
<%
   
    session.removeAttribute("tempFname");
    session.removeAttribute("tempLname");
    session.removeAttribute("tempEmail");
    session.removeAttribute("tempDob");
    session.removeAttribute("tempGender");
    session.removeAttribute("tempDoa");
    session.removeAttribute("tempSclass");
    session.removeAttribute("tempCity");
    session.removeAttribute("tempStatecode");
    session.removeAttribute("tempCountry");
%>
</body>
</html>