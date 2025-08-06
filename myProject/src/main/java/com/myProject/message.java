package com.myProject;

import java.io.IOException;
import java.io.PrintWriter;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/message")
public class message extends HttpServlet{
	public void service(HttpServletRequest req,HttpServletResponse res) throws IOException, ServletException {
		int n1 = Integer.parseInt(req.getParameter("val1"));
		int n2 = Integer.parseInt(req.getParameter("val2"));
		int sum = n1+n2;
		PrintWriter out = res.getWriter();
;		out.print("sum message = "+ sum);

		}



}
