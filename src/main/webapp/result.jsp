<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<title>Result</title>
<style>
body{font-family:Arial;background:#f4f6f8}
.box{
 width:600px;margin:auto;background:#fff;
 padding:20px;border-radius:8px
}
</style>
</head>

<body>
<div class="box">
<h2>Submitted Details</h2>

<p><b>Name:</b> <%=request.getParameter("name")%></p>
<p><b>Role:</b> <%=request.getParameter("role")%></p>
<p><b>District:</b> <%=request.getParameter("district")%></p>
<p><b>Skill:</b> <%=request.getParameter("skill")%></p>
<p><b>Daily Wage:</b> ₹<%=request.getParameter("wage")%></p>

<p><b>Discount:</b> 10% applied</p>

<p><b>Job Description:</b><br>
<%=request.getParameter("jobDesc")%></p>

<p><b>Employee Description:</b><br>
<%=request.getParameter("empDesc")%></p>

<a href="welcome.jsp">← Back</a>
</div>
</body>
</html>