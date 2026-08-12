<%@page import="java.sql.*"%>
<%@page import="MyPack.DBConnection"%>

<%
String companyEmail=(String)session.getAttribute("email");

if(companyEmail==null)
{
    response.sendRedirect("../login.jsp");
    return;
}

Connection con=DBConnection.getConnection();

PreparedStatement ps=con.prepareStatement(
"SELECT a.*,j.job_title FROM applications a INNER JOIN jobs j ON a.job_id=j.id WHERE a.company_email=? ORDER BY a.id DESC");

ps.setString(1,companyEmail);

ResultSet rs=ps.executeQuery();
%>

<!DOCTYPE html>
<html>
<head>
<title>View Applications</title>
<link href="../css/bootstrap.min.css" rel="stylesheet" type="text/css"/>
<style>

body{
    margin:0;
    padding:0;
    font-family:Arial,Helvetica,sans-serif;
    background:#f4f6f9;
}

.header{
    background:#0d6efd;
    color:white;
    text-align:center;
    padding:20px;
    font-size:28px;
    font-weight:bold;
}

.container{
    width:95%;
    margin:30px auto;
}

table{
    width:100%;
    border-collapse:collapse;
    background:white;
    box-shadow:0 5px 15px rgba(0,0,0,0.2);
    border-radius:10px;
    overflow:hidden;
}

th{
    background:#0d6efd;
    color:white;
    padding:15px;
}

td{
    padding:12px;
    text-align:center;
    border-bottom:1px solid #ddd;
}

tr:hover{
    background:#f1f5ff;
}

.acceptBtn{
    background:#198754;
    color:white;
    padding:8px 15px;
    text-decoration:none;
    border-radius:5px;
    font-weight:bold;
}

.acceptBtn:hover{
    background:#146c43;
}

.rejectBtn{
    background:#dc3545;
    color:white;
    padding:8px 15px;
    text-decoration:none;
    border-radius:5px;
    font-weight:bold;
}

.rejectBtn:hover{
    background:#bb2d3b;
}

.pending{
    color:#ff9800;
    font-weight:bold;
}

.accepted{
    color:green;
    font-weight:bold;
}

.rejected{
    color:red;
    font-weight:bold;
}

</style>
</head>

<body>
<%@include file="sidebar.jsp"%>
<div class="content">
<h2 align="center">View Applications</h2>

<table border="1" width="100%" cellpadding="10">

<tr>

<th>Job Title</th>
<th>Student</th>
<th>Email</th>
<th>Branch</th>
<th>Skills</th>
<th>Address</th>
<th>Cover Letter</th>
<th>Apply Date</th>
<th>Status</th>
<th>Action</th>

</tr>

<!-- ? YAHAN SE TUMHARA CODE PASTE HOGA -->

<%
while(rs.next())
{
%>

<tr>

<td><%=rs.getString("job_title")%></td>

<td><%=rs.getString("student_name")%></td>

<td><%=rs.getString("student_email")%></td>

<td><%=rs.getString("branch")%></td>

<td><%=rs.getString("skills")%></td>

<td><%=rs.getString("address")%></td>

<td><%=rs.getString("cover_letter")%></td>

<td><%=rs.getString("apply_date")%></td>

<td><%=rs.getString("status")%></td>

<td>

<%
if(rs.getString("status").equalsIgnoreCase("Pending"))
{
%>

<a href="updateApplication.jsp?id=<%=rs.getInt("id")%>&status=Accepted">Accept</a>

|

<a href="updateApplication.jsp?id=<%=rs.getInt("id")%>&status=Rejected">Reject</a>

<%
}
else
{
%>

Done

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
</body>
</html>