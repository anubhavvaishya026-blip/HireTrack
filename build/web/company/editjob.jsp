<%@page import="java.sql.*"%>
<%@page import="MyPack.DBConnection"%>

<%
Connection con=DBConnection.getConnection();

if(request.getMethod().equalsIgnoreCase("POST"))
{
    String id=request.getParameter("id");
    String title=request.getParameter("job_title");
    String salary=request.getParameter("salary");
    String location=request.getParameter("location");
    String skills=request.getParameter("skills");
    String description=request.getParameter("description");
    String lastDate=request.getParameter("last_date");

    PreparedStatement ps=con.prepareStatement(
    "UPDATE jobs SET job_title=?,salary=?,location=?,skills=?,description=?,last_date=? WHERE id=?");

    ps.setString(1,title);
    ps.setString(2,salary);
    ps.setString(3,location);
    ps.setString(4,skills);
    ps.setString(5,description);
    ps.setString(6,lastDate);
    ps.setString(7,id);

    ps.executeUpdate();

    response.sendRedirect("managejobs.jsp");
    return;
}

String id=request.getParameter("id");

PreparedStatement ps=con.prepareStatement("SELECT * FROM jobs WHERE id=?");
ps.setString(1,id);

ResultSet rs=ps.executeQuery();

rs.next();
%>

<!DOCTYPE html>
<html>
<head>
<title>Edit Job</title>

<style>

body{
background:#f4f6f9;
font-family:Arial;
}

.box{
width:500px;
margin:30px auto;
background:white;
padding:20px;
box-shadow:0 0 10px gray;
border-radius:10px;
}

input,textarea{
width:100%;
padding:10px;
margin-top:8px;
margin-bottom:15px;
}

button{
width:100%;
padding:12px;
background:#007bff;
color:white;
border:none;
font-size:17px;
cursor:pointer;
}

</style>

</head>

<body>
<%@include file="sidebar.jsp"%>
<div class="content">
<div class="box">

<h2>Edit Job</h2>

<form method="post">

<input type="hidden" name="id" value="<%=rs.getInt("id")%>">

Job Title
<input type="text" name="job_title" value="<%=rs.getString("job_title")%>">

Salary
<input type="text" name="salary" value="<%=rs.getString("salary")%>">

Location
<input type="text" name="location" value="<%=rs.getString("location")%>">

Skills
<input type="text" name="skills" value="<%=rs.getString("skills")%>">

Description
<textarea name="description"><%=rs.getString("description")%></textarea>

Last Date
<input type="date" name="last_date" value="<%=rs.getString("last_date")%>">

<button>Update Job</button>

</form>

</div>
</div>
</body>
</html>