I<%@page import="java.sql.*"%>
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
"SELECT a.*,j.job_title,j.company_name FROM applications a INNER JOIN jobs j ON a.job_id=j.id WHERE a.student_email=? ORDER BY a.id DESC");

ps.setString(1,studentEmail);

ResultSet rs=ps.executeQuery();
%>

<!DOCTYPE html>
<html>
<head>

<title>My Applications</title>
<link href="../css/bootstrap.min.css" rel="stylesheet" type="text/css"/>
<style>

body{
margin:0;
padding:0;
font-family:Arial;
background:#f2f2f2;
}

.container{
width:95%;
margin:30px auto;
}

h2{
text-align:center;
color:#0d6efd;
}

table{
width:100%;
border-collapse:collapse;
background:white;
box-shadow:0px 0px 10px gray;
}

th{
background:#0d6efd;
color:white;
padding:12px;
}

td{
padding:10px;
text-align:center;
border:1px solid #ddd;
}

.pending{
color:orange;
font-weight:bold;
}

.accept{
color:green;
font-weight:bold;
}

.reject{
color:red;
font-weight:bold;
}

</style>

</head>

<body>
<%@include file="navbar.jsp"%>
<div class="main">
<div class="container">

<h2>My Applications</h2>

<table>

<tr>

<th>S.No</th>
<th>Job Title</th>
<th>Company</th>
<th>Apply Date</th>
<th>Status</th>
<th>Action</th>

</tr>

<%

int i=1;

while(rs.next())
{

%>
<tr>

<td><%=i++%></td>

<td><%=rs.getString("job_title")%></td>

<td><%=rs.getString("company_name")%></td>

<td><%=rs.getString("apply_date")%></td>

<%
String status=rs.getString("status");
%>

<td>

<%
if(status.equalsIgnoreCase("Pending"))
{
%>

<span class="pending">Pending</span>

<%
}
else if(status.equalsIgnoreCase("Accepted"))
{
%>

<span class="accept">Accepted</span>

<%
}
else
{
%>

<span class="reject">Rejected</span>

<%
}
%>

</td>

<td>

<%


if(status.equalsIgnoreCase("Pending"))
{
%>

<a href="editapplication.jsp?id=<%=rs.getInt("id")%>"
style="background:#28a745;color:white;padding:6px 12px;
text-decoration:none;border-radius:5px;">Edit</a>

&nbsp;

<a href="deleteapplication.jsp?id=<%=rs.getInt("id")%>"
onclick="return confirm('Are you sure you want to delete this application?');"
style="background:#dc3545;color:white;padding:6px 12px;
text-decoration:none;border-radius:5px;">Delete</a>

<%
}
else
{
%>

<span style="color:red;font-weight:bold;">Not Allowed</span>

<%
}
%>

</td>

</tr>

<%

}

%>

</table>

</div>
</div>
</body>

</html>