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

/* Total Selected Students */
PreparedStatement psCount=con.prepareStatement(
"SELECT COUNT(*) FROM applications a INNER JOIN jobs j ON a.job_id=j.id WHERE j.company_email=? AND a.status='Accepted'");
psCount.setString(1,companyEmail);
ResultSet rsCount=psCount.executeQuery();

int total=0;
if(rsCount.next())
{
    total=rsCount.getInt(1);
}

/* Accepted Students List */
PreparedStatement ps=con.prepareStatement(
"SELECT a.id,a.apply_date,a.status,s.name,s.email,s.mobile,s.branch,s.skills,s.address,j.job_title FROM applications a INNER JOIN student s ON a.student_email=s.email INNER JOIN jobs j ON a.job_id=j.id WHERE j.company_email=? AND a.status='Accepted' ORDER BY a.id DESC");
ps.setString(1,companyEmail);

ResultSet rs=ps.executeQuery();
%>

<!DOCTYPE html>
<html>
<head>

<title>Accepted Applications</title>

<link rel="stylesheet" href="../css/bootstrap.min.css">

<style>

body{
background:#f5f7fb;
}

.container{
margin-left:270px;
padding:30px;
}

.card{
border:none;
border-radius:10px;
box-shadow:0 0 10px rgba(0,0,0,.1);
margin-bottom:20px;
}

.table th{
background:#0d6efd;
color:white;
text-align:center;
}

.table td{
text-align:center;
vertical-align:middle;
}

.badge{
font-size:15px;
padding:8px 12px;
}

</style>

</head>

<body>

<%@include file="sidebar.jsp"%>
<div class="content">
<div class="container">

<div class="card p-4">

<h2 class="text-primary">
Accepted Applications
</h2>

<hr>

<h4>
Total Selected Students :
<span class="badge bg-success">
<%=total%>
</span>
</h4>

</div>

<div class="card p-4">

<table class="table table-bordered table-hover">

<tr>

<th>ID</th>
<th>Student Name</th>
<th>Email</th>
<th>Mobile</th>
<th>Branch</th>
<th>Skills</th>
<th>address</th>
<th>Job Title</th>
<th>Apply Date</th>
<th>Status</th>

</tr>

<%

while(rs.next())
{

%>

<tr>

<td><%=rs.getInt("id")%></td>

<td><%=rs.getString("name")%></td>

<td><%=rs.getString("email")%></td>

<td><%=rs.getString("mobile")%></td>

<td><%=rs.getString("branch")%></td>

<td><%=rs.getString("skills")%></td>

<td><%=rs.getString("address")%></td>

<td><%=rs.getString("job_title")%></td>

<td><%=rs.getString("apply_date")%></td>

<td>

<span class="badge bg-success">

<%=rs.getString("status")%>

</span>

</td>

</tr>

<%

}

%>

</table>

</div>

</div>
</div>
</body>

</html>