package com.myProject;

import java.io.IOException;
import java.io.PrintWriter;

import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class add extends HttpServlet {
public void service(HttpServletRequest req , HttpServletResponse res) throws IOException{
	PrintWriter out= res.getWriter();
	int sum = (int)req.getAttribute("k");
	out.print("second server"+ sum);
}
}
