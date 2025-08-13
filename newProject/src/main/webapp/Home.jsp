
<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%
    String userName = request.getParameter("name");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Home Page</title>
    <style>
        body {
            font-family: sans-serif;
            background: #f0f8ff;
            padding: 40px;
        }
        .container {
            max-width: 600px;
            margin: auto;
            background: white;
            padding: 25px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
            border-radius: 10px;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Welcome, <%= userName %>!</h1>
        <p>You have successfully logged in.</p>
        <p><a href="Logout.jsp">Logout</a></p>
    </div>
</body>
</html>
