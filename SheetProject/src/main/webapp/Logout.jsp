<%@ page language="java" contentType="text/html; charset=UTF-8" import="java.sql.*" %>
<%
session.setAttribute("toastMessage", "You have been logged out successfully.");
    session.setAttribute("toastType", "success");

    
    Cookie[] cookies = request.getCookies();
    if (cookies != null) {
        for (Cookie cookie : cookies) {
            if ("username".equals(cookie.getName())) {
                cookie.setMaxAge(0);
                response.addCookie(cookie);
                break; }
        }
    }
    response.sendRedirect("Login.jsp");
%>