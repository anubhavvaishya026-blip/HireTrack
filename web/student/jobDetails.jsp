<%@page import="java.sql.*"%>
<%@page import="MyPack.DBConnection"%>

<%
String studentEmail=(String)session.getAttribute("email");

if(studentEmail==null)
{
    response.sendRedirect("../login.jsp");
    return;
}

String id=request.getParameter("id");

Connection con=DBConnection.getConnection();

PreparedStatement ps=con.prepareStatement("SELECT * FROM jobs WHERE id=?");
ps.setInt(1,Integer.parseInt(id));

ResultSet rs=ps.executeQuery();
%>

<!DOCTYPE html>
<html>
<head>

<title>Job Details</title>

<style>

body{
margin:0;
padding:0;
background:#f2f2f2;
font-family:Arial;
}

.container{
width:70%;
margin:40px auto;
background:white;
padding:30px;
border-radius:10px;
box-shadow:0 0 10px gray;
}

h1{
text-align:center;
color:#0d6efd;
margin-bottom:30px;
}

table{
width:100%;
border-collapse:collapse;
}

td{
padding:12px;
font-size:18px;
border-bottom:1px solid #ddd;
}

.title{
font-weight:bold;
width:220px;
}

.btn{
display:inline-block;
margin-top:30px;
padding:12px 25px;
background:#198754;
color:white;
text-decoration:none;
border-radius:5px;
font-size:18px;
}

.btn:hover{
background:#146c43;
}

.back{
background:#0d6efd;
margin-left:10px;
}

.back:hover{
background:#084298;
}

</style>

</head>

<body>

<div class="container">

<h1>Job Details</h1>

<%

if(rs.next())
{

%>

<table>

<tr>
<td class="title">Job Title</td>
<td><%=rs.getString("job_title")%></td>
</tr>

<tr>
<td class="title">Company Name</td>
<td><%=rs.getString("company_name")%></td>
</tr>

<tr>
<td class="title">Company Email</td>
<td><%=rs.getString("company_email")%></td>
</tr>

<tr>
<td class="title">Location</td>
<td><%=rs.getString("location")%></td>
</tr>

<tr>
<td class="title">Salary</td>
<td><%=rs.getString("salary")%></td>
</tr>

<tr>
<td class="title">Job Type</td>
<td><%=rs.getString("job_type")%></td>
</tr>

<tr>
<td class="title">Description</td>
<td><%=rs.getString("description")%></td>
</tr>

<tr>
<td class="title">Skills</td>
<td><%=rs.getString("skills")%></td>
</tr>

<tr>
<td class="title">Last Date</td>
<td><%=rs.getString("last_date")%></td>
</tr>

<tr>
<td class="title">Posted Date</td>
<td><%=rs.getString("posted_date")%></td>
</tr>

</table>
<a href="applyForm.jsp?id=<%=rs.getInt("id")%>" class="btn">
Apply Now
</a>

<a href="jobs.jsp" class="btn back">
    Back
</a>


<%
}
else
{
%>

<h2 style="color:red;text-align:center;">
Job Not Found
</h2>

<%
}
%>

</div>

</body>
</html>