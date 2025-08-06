<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>

<body>
<% int n1 = Integer.parseInt(request.getParameter("val1"));
int n2 = Integer.parseInt(request.getParameter("val2"));
int sum = n1+n2;
out.print("sum = "+ sum);
%>

</body>
</html>