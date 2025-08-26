<%@ page language="java" contentType="text/html; charset=UTF-8" import="java.sql.*,java.time.*,java.time.temporal.ChronoUnit"%>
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
    }
    
    if(userName == null){
        session.setAttribute("toastMessage", "Please log in to view this page.");
        session.setAttribute("toastType", "error");
        response.sendRedirect("Login.jsp");
        return;
    }

    String jdbcURL = "jdbc:mysql://localhost:3306/java_intern_project";
    String dbUser = "root"; 
    String dbPassword = "yash98305"; 
    Connection conn = null;
    PreparedStatement pstmt = null;
    ResultSet rs = null;
    String toastMsg = null;
    String toastType = null;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(jdbcURL, dbUser, dbPassword);
        String sql = "SELECT `First Name`, `Last Name`, `Gender`, `Date of Birth`, `class`, `city`, `State Code`, `Country`, email FROM student";
        pstmt = conn.prepareStatement(sql);
        rs = pstmt.executeQuery();

    }  catch (Exception e) {
        toastMsg = "Error: " + e.getMessage();
        toastType = "error";
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Home Page</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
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
        }
    
        .container {
            max-width: 900px;
            margin: auto;
            margin-top: 20px;
            background: white;
            padding: 25px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            border-radius: 10px;
        }
    
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }
    
        th,
        td {
            border: 1px solid #ccc;
            padding: 10px;
            text-align: center;
        }
    
        th {
            background: #4CAF50;
            color: white;
        }
    
        a.action {
            margin: 0 5px;
            text-decoration: none;
            color: #007bff;
        }
    
        a.action:hover {
            text-decoration: underline;
        }

        .search-container {
            margin-bottom: 20px;
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            align-items: center;
            justify-content: flex-end;
        }
        
        .search-container input {
            padding: 8px 12px;
            border: 1px solid #ccc;
            border-radius: 4px;
            width: 250px;
        }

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
    
    function filterTable() {
        
        const input = document.getElementById('searchInput');
        const filter = input.value.toLowerCase();
        
        const table = document.getElementById('studentTable');
        const tr = table.getElementsByTagName('tr');

        for (let i = 0; i < tr.length; i++) {
            const firstNameCell = tr[i].getElementsByTagName('td')[0];
            const lastNameCell = tr[i].getElementsByTagName('td')[1];
            const locationCell = tr[i].getElementsByTagName('td')[5];
            const emailCell = tr[i].querySelector('.email-data');
            
            if (firstNameCell && lastNameCell && locationCell && emailCell) {
                const firstName = firstNameCell.textContent || firstNameCell.innerText;
                const lastName = lastNameCell.textContent || lastNameCell.innerText;
                const location = locationCell.textContent || locationCell.innerText;
                const email = emailCell.textContent || emailCell.innerText;

                const combinedText = (firstName + " " + lastName + " " + location + " " + email).toLowerCase();
                
                if (combinedText.indexOf(filter) > -1) {
                    tr[i].style.display = ""; 
                } else {
                    tr[i].style.display = "none";
                }
            }
        }
    }
   
    </script>
</head>
<body>
<%
    String sessionToastMsg = (String) session.getAttribute("toastMessage");
    String sessionToastType = (String) session.getAttribute("toastType");
    if (sessionToastMsg != null) {
%>
    <script> showToast("<%= sessionToastMsg %>", "<%= sessionToastType %>"); </script>
<%
        session.removeAttribute("toastMessage");
        session.removeAttribute("toastType");
    }
    if (toastMsg != null) {
%>
    <script> showToast("<%= toastMsg %>", "<%= toastType %>"); </script>
<%
    }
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
    <div class="container">
        <h1>Welcome, <%= userName %>!</h1>
        <p style="margin-bottom: 20px;">You have successfully logged in.</p>
        
        <div class="search-container">
            <input type="text" id="searchInput" onkeyup="filterTable()" placeholder="Search by name, email, or city...">
        </div>
        <h2>Student List</h2>
        <table id="studentTable">
            <thead>
                <tr>
                    <th>First Name</th>
                    <th>Last Name</th>
                    <th>Gender</th>
                    <th>Age</th>
                    <th>Class</th>
                    <th>Location</th>
                </tr>
            </thead>
            <tbody>
                <%
                    if (rs != null) {
                        if (!rs.isBeforeFirst()) {  
                %>
                            <tr>
                                <td colspan="6">No data found</td>
                            </tr>
                <%
                        } else {
                            while (rs.next()) {
                               
                                String fname = rs.getString("First Name");
                                String lname = rs.getString("Last Name");
                                String gender = rs.getString("Gender");
                                java.sql.Date dob = rs.getDate("Date of Birth");
                                String className = rs.getString("class");
                                String city = rs.getString("city");
                                String state = rs.getString("State Code");
                                String country = rs.getString("Country");
                                String email = rs.getString("email");

                               
                                String ageStr = "";
                                if(dob != null){
                                    LocalDate birthDate = dob.toLocalDate();
                                    LocalDate today = LocalDate.now();
                                    long years = ChronoUnit.YEARS.between(birthDate, today);
                                    LocalDate afterYears = birthDate.plusYears(years);
                                    long weeks = ChronoUnit.WEEKS.between(afterYears, today);
                                    LocalDate afterWeeks = afterYears.plusWeeks(weeks);
                                    long days = ChronoUnit.DAYS.between(afterWeeks, today);
                                    
                                    StringBuilder ageBuilder = new StringBuilder();
                                    if (years > 0) ageBuilder.append(years).append(" years, ");
                                    if (weeks > 0) ageBuilder.append(weeks).append(" weeks, ");
                                    if (days > 0) ageBuilder.append(days).append(" days, ");
                                    
                                    if (ageBuilder.length() > 2) {
                                        ageStr = ageBuilder.substring(0, ageBuilder.length() - 2);
                                    } else {
                                        ageStr = "0 years";
                                    }
                                }

                                
                                String location = city + ", " + state + ", " + country;
                %>
                                <tr>
                                    <td><%= fname %></td>
                                    <td><%= lname %></td>
                                    <td><%= gender %></td>
                                    <td><%= ageStr %></td>
                                    <td><%= className %></td>
                                    <td><%= location %></td>
                                    <td class="email-data" style="display:none;"><%= email %></td>
                                </tr>
                <%
                            }
                        }
                    }
                %>
            </tbody>
        </table>
    </div>
<%
    
    if (rs != null) try { rs.close(); } catch (Exception ignored) {}
    if (pstmt != null) try { pstmt.close(); } catch (Exception ignored) {}
    if (conn != null) try { conn.close(); } catch (Exception ignored) {}
%>
</body>
</html>