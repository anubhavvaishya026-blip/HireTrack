<%@page import="java.sql.*"%>
<%@page import="MyPack.DBConnection"%>

<%
String email=(String)session.getAttribute("email");

if(email==null)
{
    response.sendRedirect("../login.jsp");
    return;
}

String id=request.getParameter("id");

Connection con=DBConnection.getConnection();

PreparedStatement ps=con.prepareStatement(
"select * from jobs where id=?");

ps.setInt(1,Integer.parseInt(id));

ResultSet rs=ps.executeQuery();

if(!rs.next())
{
    out.println("<h2>Job Not Found</h2>");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>

<title>Apply Job</title>

<style>

body{
font-family:Arial;
background:#f2f2f2;
}

.container{

width:650px;

margin:40px auto;

background:white;

padding:25px;

border-radius:10px;

box-shadow:0px 0px 10px gray;

}

input,textarea{

width:100%;

padding:10px;

margin-top:8px;

margin-bottom:18px;

border:1px solid #ccc;

border-radius:5px;

font-size:15px;

}

input[type=submit]{

background:#0d6efd;

color:white;

cursor:pointer;

border:none;

}

input[type=submit]:hover{

background:#084298;

}

</style>

</head>

<body>

<div class="container">

<h2 align="center">Apply Job</h2>

<form action="applyJob.jsp"
method="post">

<input type="hidden"
name="job_id"
value="<%=rs.getInt("id")%>">

<h3><%=rs.getString("job_title")%></h3>



<label>Cover Letter</label>

<textarea
name="cover_letter"
rows="6"
placeholder="Write Cover Letter"
required></textarea>

<input type="submit"
value="Apply Job">

</form>

</div>

</body>

</html>