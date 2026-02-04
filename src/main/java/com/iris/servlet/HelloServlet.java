package com.iris.servlet;

import java.io.IOException;
import java.io.PrintWriter;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/hello")
public class HelloServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        String name = request.getParameter("name");
        String location = request.getParameter("location");
        String role = request.getParameter("role");

        out.println("<html><head><title>Submission Result</title></head><body>");
        out.println("<h2>Submission Details</h2>");

        out.println("<p><b>Name:</b> " + name + "</p>");
        out.println("<p><b>Location:</b> " + location + "</p>");
        out.println("<p><b>Role:</b> " + role + "</p>");

        if ("employee".equals(role)) {

            String level = request.getParameter("level");
            String description = request.getParameter("description");
            String[] skills = request.getParameterValues("skills");

            out.println("<h3>Employee Profile</h3>");
            out.println("<p><b>Experience:</b> " + level + "</p>");
            out.println("<p><b>Description:</b> " + description + "</p>");

            out.print("<p><b>Skills:</b> ");
            if (skills != null) {
                for (String s : skills) {
                    out.print(s + " ");
                }
            } else {
                out.print("None");
            }
            out.println("</p>");

            out.println("<p style='color:green'><b>Offer:</b> 10% discount for first 3 jobs</p>");
        }

        if ("client".equals(role)) {
            String company = request.getParameter("company");
            String jobTitle = request.getParameter("jobTitle");

            out.println("<h3>Client Details</h3>");
            out.println("<p><b>Company:</b> " + company + "</p>");
            out.println("<p><b>Job Title:</b> " + jobTitle + "</p>");
        }

        out.println("<br><a href='iris.jsp'>Go Back</a>");
        out.println("</body></html>");
    }
}









              