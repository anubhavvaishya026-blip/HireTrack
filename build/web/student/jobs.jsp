<%@page import="java.sql.*"%>
<%@page import="MyPack.DBConnection"%>

<%
String studentEmail=(String)session.getAttribute("email");

if(studentEmail==null)
{
    response.sendRedirect("../login.jsp");
    return;
}

Connection con=DBConnection.getConnection();

PreparedStatement ps=con.prepareStatement(
"SELECT * FROM jobs ORDER BY posted_date DESC");

ResultSet rs=ps.executeQuery();
%>

<!DOCTYPE html>
<html>
<head>

<title>Available Jobs</title>
<link href="../css/bootstrap.min.css" rel="stylesheet" type="text/css"/>
<link href="../css/bootstrap-icons.css" rel="stylesheet" type="text/css"/>
<style>

body{
margin:0;
padding:0;
background:#f5f5f5;
font-family:Arial;
}

.header{
background:#0d6efd;
color:white;
padding:20px;
text-align:center;
font-size:28px;
font-weight:bold;
}

.container{
width:90%;
margin:auto;
margin-top:30px;
}

.card{

background:white;

border-radius:10px;

padding:20px;

margin-bottom:20px;

box-shadow:0 2px 10px rgba(0,0,0,.2);

}

.card h2{

margin-top:0;

color:#0d6efd;

}

.info{

margin:8px 0;

font-size:16px;

}

.btn{

display:inline-block;

margin-top:15px;

padding:10px 20px;

background:#0d6efd;

color:white;

text-decoration:none;

border-radius:5px;

}

.btn:hover{

background:#084298;

}

</style>

</head>

<body>
   <%@include file="navbar.jsp"%>
<div class="main">
<div class="header">


Available Jobs

</div>

<div class="container">

<%

while(rs.next())

{

%>

<div class="card">

<h2><%=rs.getString("job_title")%></h2>

<div class="info">

<b>Company :</b>

<%=rs.getString("company_name")%>

</div>

<div class="info">

<b>Location :</b>

<%=rs.getString("location")%>

</div>

<div class="info">

<b>Salary :</b>

<%=rs.getString("salary")%>

</div>

<div class="info">

<b>Job Type :</b>

<%=rs.getString("job_type")%>

</div>

<div class="info">

<b>Skills :</b>

<%=rs.getString("skills")%>

</div>

<div class="info">

<b>Last Date :</b>

<%=rs.getString("last_date")%>

</div>

<a class="btn"

href="jobDetails.jsp?id=<%=rs.getInt("id")%>">

View Details

</a>

</div>

<%

}

%>

</div>
</div>
</body>

</html>