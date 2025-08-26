<%@ page language="java" contentType="text/html; charset=UTF-8" import="java.sql.*, java.time.*, java.time.temporal.ChronoUnit, java.util.*" %>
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
    Connection conn = null;
    PreparedStatement pstmt = null;
    ResultSet rs = null;
    String toastMessage = null;
    String toastType = "info";

    String action = request.getParameter("action");
    String id = request.getParameter("id");

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(jdbcURL, dbUser, dbPassword);

        if ("delete".equals(action) && id != null) {
            String deleteSql = "DELETE FROM student WHERE id = ?";
            pstmt = conn.prepareStatement(deleteSql);
            pstmt.setInt(1, Integer.parseInt(id));
            int rowsAffected = pstmt.executeUpdate();
            if (rowsAffected > 0) {
                toastMessage = "Student deleted successfully!";
                toastType = "success";
            } else {
                toastMessage = "Failed to delete student.";
                toastType = "error";
            }
            pstmt.close();
        } else if ("update".equals(action)) {
            String studentId = request.getParameter("id");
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

            if (fname == null || fname.trim().isEmpty() || email == null || email.trim().isEmpty() ||
                dob == null || dob.trim().isEmpty() || gender == null || gender.trim().isEmpty() ||
                doa == null || doa.trim().isEmpty()) {
                toastMessage = "Required fields missing.";
                toastType = "error";
            } else {
                LocalDate birthDate = LocalDate.parse(dob);
                LocalDate admissionDate = LocalDate.parse(doa);
                if (Period.between(birthDate, LocalDate.now()).getYears() < 18) {
                    toastMessage = "Age must be 18 or above.";
                    toastType = "error";
                } else if (admissionDate.isAfter(LocalDate.now())) {
                    toastMessage = "Admission date cannot be in the future.";
                    toastType = "error";
                } else {
                    String checkEmailSql = "SELECT id FROM student WHERE Email = ? AND id != ?";
                    PreparedStatement checkPstmt = conn.prepareStatement(checkEmailSql);
                    checkPstmt.setString(1, email);
                    checkPstmt.setInt(2, Integer.parseInt(studentId));
                    ResultSet checkRs = checkPstmt.executeQuery();
                    if (checkRs.next()) {
                        toastMessage = "Email already exists for another student.";
                        toastType = "error";
                    } else {
                        String updateSql = "UPDATE student SET `First Name`=?, `Last Name`=?, Email=?, `Date of Birth`=?, Gender=?, `Date of Admission`=?, class=?, city=?, `State Code`=?, Country=? WHERE id=?";
                        pstmt = conn.prepareStatement(updateSql);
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
                        pstmt.setInt(11, Integer.parseInt(studentId));
                        int rowsAffected = pstmt.executeUpdate();
                        if (rowsAffected > 0) {
                            toastMessage = "Student updated successfully!";
                            toastType = "success";
                        } else {
                            toastMessage = "No changes were made to the student's data.";
                            toastType = "info";
                        }
                    }
                    checkRs.close();
                    checkPstmt.close();
                }
            }
        }

        String selectSql = "SELECT id, `First Name`, `Last Name`, Email, `Date of Birth`, Gender, `Date of Admission`, class, city, `State Code`, Country FROM student ORDER BY id ASC";
        pstmt = conn.prepareStatement(selectSql);
        rs = pstmt.executeQuery();

    } catch (Exception e) {
        toastMessage = "An error occurred: " + e.getMessage();
        toastType = "error";
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Update Student Page</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        nav {
            background: #fff;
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
            background: #f0f0f0;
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
            cursor: pointer;
        }

        a.action:hover {
            text-decoration: underline;
        }

        .container {
            background: #fff;
            padding: 40px 50px;
            border-radius: 12px;
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.15);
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

        .form-group span {
            color: red;
        }

        .form-group input:focus,
        .form-group select:focus {
            border-color: #007bff;
            box-shadow: 0 0 4px rgba(0, 123, 255, 0.3);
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

        /* Modal */
        #editModal {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.5);
            align-items: center;
            justify-content: center;
        }

        #editModal .modal-content {
            background: #fff;
            padding: 20px;
            border-radius: 10px;
            margin-top: 90px;
            position: relative;
        }

        .close-btn {
            position: absolute;
            top: 10px;
            right: 15px;
            cursor: pointer;
            font-size: 20px;
            color: #555;
        }

        .close-btn:hover {
            color: #000;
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
        
        .email-data {
            display: none;
        }
        
        /* New class for no data message */
        .no-data-row {
            text-align: center;
            font-style: italic;
            color: #888;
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
                    background: type === "error" ? "red" : (type === "success" ? "green" : "blue"),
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
            const tableBody = document.getElementById('studentTableBody');
            const tr = tableBody.getElementsByTagName('tr');
            let found = false;

            for (let i = 0; i < tr.length; i++) {
                // Check if the row is the "No data found" row
                if (tr[i].classList.contains('no-data-row')) {
                    continue; // Skip this row
                }
                
                const firstNameCell = tr[i].getElementsByTagName('td')[0];
                const lastNameCell = tr[i].getElementsByTagName('td')[1];
                const locationCell = tr[i].getElementsByTagName('td')[5];
                const emailCell = tr[i].getElementsByClassName('email-data')[0];

                if (firstNameCell && lastNameCell && locationCell && emailCell) {
                    const firstName = firstNameCell.textContent || firstNameCell.innerText;
                    const lastName = lastNameCell.textContent || lastNameCell.innerText;
                    const location = locationCell.textContent || locationCell.innerText;
                    const email = emailCell.textContent || emailCell.innerText;
                    
                    const combinedText = (firstName + " " + lastName + " " + location + " " + email).toLowerCase();

                    if (combinedText.indexOf(filter) > -1) {
                        tr[i].style.display = "";
                        found = true;
                    } else {
                        tr[i].style.display = "none";
                    }
                }
            }
            
            // Check if no students were found and display a message
            const noDataRow = document.querySelector('.no-data-row');
            if (noDataRow) {
                if (!found && filter !== '') {
                    noDataRow.style.display = ""; // Show "No data found" for filtered searches
                } else {
                    noDataRow.style.display = "none"; // Hide "No data found" when results are present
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
    <script>showToast("<%= sessionToastMsg %>", "<%= sessionToastType %>");</script>
<%
        session.removeAttribute("toastMessage");
        session.removeAttribute("toastType");
    }
    if (toastMessage != null) {
%>
    <script>showToast("<%= toastMessage %>", "<%= toastType %>");</script>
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
    <h2>Update Student</h2>
    <div class="search-container">
        <input type="text" id="searchInput" onkeyup="filterTable()" placeholder="Search by name, email, or city...">
    </div>
    <table id="studentTable">
        <thead>
            <tr>
                <th>First Name</th>
                <th>Last Name</th>
                <th>Gender</th>
                <th>Age</th>
                <th>Class</th>
                <th>Location</th>
                <th>Action</th>
            </tr>
        </thead>
        <tbody id="studentTableBody">
            <%
                try {
                    boolean hasData = false;
                    if (rs != null) {
                        if (rs.isBeforeFirst()) {
                            hasData = true;
                            while (rs.next()) {
                                int studentId = rs.getInt("id");
                                String fname = rs.getString("First Name");
                                String lname = rs.getString("Last Name");
                                String email = rs.getString("Email");
                                String gender = rs.getString("Gender");
                                java.sql.Date dob = rs.getDate("Date of Birth");
                                java.sql.Date doa = rs.getDate("Date of Admission");
                                String className = rs.getString("class");
                                String city = rs.getString("city");
                                String state = rs.getString("State Code");
                                String country = rs.getString("Country");
                                String ageStr = "";

                                if (dob != null) {
                                    LocalDate birthDate = dob.toLocalDate();
                                    LocalDate today = LocalDate.now();
                                    long years = ChronoUnit.YEARS.between(birthDate, today);
                                    LocalDate afterYears = birthDate.plusYears(years);
                                    long weeks = ChronoUnit.WEEKS.between(afterYears, today);
                                    LocalDate afterWeeks = afterYears.plusWeeks(weeks);
                                    long days = ChronoUnit.DAYS.between(afterWeeks, today);
                                    ageStr = String.format("%d years, %d weeks, %d days", years, weeks, days);
                                }
                                String location = String.format("%s, %s, %s", city, state, country);
            %>
            <tr>
                <td><%= fname %></td>
                <td><%= lname %></td>
                <td><%= gender %></td>
                <td><%= ageStr %></td>
                <td><%= className %></td>
                <td><%= location %></td>
                <td>
                    <a class="action" href="#" onclick="openModal(
                        '<%= String.valueOf(studentId) %>',
                        '<%= fname %>',
                        '<%= lname %>',
                        '<%= email %>',
                        '<%= dob != null ? dob.toString() : "" %>',
                        '<%= gender %>',
                        '<%= doa != null ? doa.toString() : "" %>',
                        '<%= className %>',
                        '<%= city %>',
                        '<%= state %>',
                        '<%= country %>'
                    ); return false;">Edit</a>
                    <a href="?action=delete&id=<%= studentId %>" class="action" onclick="return confirm('Are you sure you want to delete this student?')">Delete</a>
                </td>
                <td class="email-data"><%= email %></td>
            </tr>
            <%
                            }
                        }
                    }
                    if (!hasData) {
            %>
            <tr class="no-data-row">
                <td colspan="7">No data found</td>
            </tr>
            <%
                    }
                } catch (Exception e) {
            %>
            <tr>
                <td colspan="7">Error: <%= e.getMessage() %></td>
            </tr>
            <%
                } finally {
                    if (rs != null) try { rs.close(); } catch (Exception ignored) {}
                    if (pstmt != null) try { pstmt.close(); } catch (Exception ignored) {}
                    if (conn != null) try { conn.close(); } catch (Exception ignored) {}
                }
            %>
        </tbody>
    </table>
</div>

<div id="editModal">
    <div class="container modal-content">
        <span class="close-btn" onclick="closeModal()">&times;</span>
        <h2>Edit Student</h2>
        <form id="editForm" action="UpdateStudent.jsp" method="post">
            <input type="hidden" name="action" value="update">
            <input type="hidden" name="id" id="editId">
            <div class="form-group">
                <label for="editFname">First Name <span>*</span></label>
                <input type="text" id="editFname" name="fname" maxlength="50" required>
            </div>
            <div class="form-group">
                <label for="editLname">Last Name</label>
                <input type="text" id="editLname" name="lname" maxlength="50">
            </div>
            <div class="form-group">
                <label for="editEmail">Email <span>*</span></label>
                <input type="email" id="editEmail" name="email" maxlength="100" required>
            </div>
            <div class="form-group">
                <label for="editDob">Date Of Birth <span>*</span></label>
                <input type="date" id="editDob" name="dob" required>
            </div>
            <div class="form-group">
                <label for="editGender">Gender <span>*</span></label>
                <select id="editGender" name="gender" required>
                    <option value="">--Select--</option>
                    <option value="Male">Male</option>
                    <option value="Female">Female</option>
                </select>
            </div>
            <div class="form-group">
                <label for="editDoa">Date of Admission <span>*</span></label>
                <input type="date" id="editDoa" name="doa" required>
            </div>
            <div class="form-group">
                <label for="editClass">Class</label>
                <input type="text" id="editClass" name="sclass" maxlength="10">
            </div>
            <div class="form-group">
                <label for="editCity">City</label>
                <input type="text" id="editCity" name="city" maxlength="50">
            </div>
            <div class="form-group">
                <label for="editState">State Code</label>
                <input type="text" id="editState" name="statecode" maxlength="2" style="text-transform: uppercase;">
            </div>
            <div class="form-group">
                <label for="editCountry">Country</label>
                <input type="text" id="editCountry" name="country" maxlength="50">
            </div>
            <button type="submit" class="submit-btn">Update</button>
        </form>
    </div>
</div>

<script>
    function openModal(id, fname, lname, email, dob, gender, doa, sclass, city, state, country) {
        document.getElementById("editId").value = id;
        document.getElementById("editFname").value = fname;
        document.getElementById("editLname").value = lname;
        document.getElementById("editEmail").value = email;
        document.getElementById("editDob").value = dob;
        document.getElementById("editDoa").value = doa;
        document.getElementById("editClass").value = sclass;
        document.getElementById("editCity").value = city;
        document.getElementById("editState").value = state;
        document.getElementById("editCountry").value = country;

        const genderSelect = document.getElementById("editGender");
        for (let i = 0; i < genderSelect.options.length; i++) {
            if (genderSelect.options[i].value === gender) {
                genderSelect.options[i].selected = true;
                break;
            }
        }

        document.getElementById("editModal").style.display = "flex";
    }

    function closeModal() {
        document.getElementById("editModal").style.display = "none";
    }
</script>

</body>
</html>