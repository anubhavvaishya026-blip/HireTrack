<%@page import="java.sql.*"%>
<%@page import="MyPack.DBConnection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
String role=(String)session.getAttribute("role");

if(role==null || !role.equals("admin"))
{
    response.sendRedirect("../login.jsp");
    return;
}

Connection con=DBConnection.getConnection();

String search="";

if(request.getParameter("search")!=null)
{
    search=request.getParameter("search");
}

PreparedStatement ps;

if(search.equals(""))
{
    ps=con.prepareStatement(
    "SELECT * FROM jobs ORDER BY id DESC");
}
else
{
    ps=con.prepareStatement(
    "SELECT * FROM jobs WHERE title LIKE ? OR company_email LIKE ? OR location LIKE ? ORDER BY id DESC");

    ps.setString(1,"%"+search+"%");
    ps.setString(2,"%"+search+"%");
    ps.setString(3,"%"+search+"%");
}

ResultSet rs=ps.executeQuery();
%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Manage Jobs</title>

<link href="../css/bootstrap.min.css" rel="stylesheet">

<style>

*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:'Segoe UI',sans-serif;
}

body{
background:#eef3f8;
}

/* Sidebar */

.sidebar{
position:fixed;
left:0;
top:0;
width:250px;
height:100vh;
background:linear-gradient(180deg,#111827,#2563eb);
padding:20px;
overflow:auto;
}

.sidebar h2{
color:white;
text-align:center;
margin-bottom:35px;
}

.sidebar a{
display:block;
padding:14px;
margin:10px 0;
text-decoration:none;
color:white;
border-radius:10px;
transition:.3s;
}

.sidebar a:hover{
background:rgba(255,255,255,.15);
padding-left:20px;
}

/* Navbar */

.navbar{
margin-left:250px;
height:75px;
background:white;
display:flex;
justify-content:space-between;
align-items:center;
padding:0 30px;
box-shadow:0 3px 15px rgba(0,0,0,.08);
}

/* Main */

.main{
margin-left:250px;
padding:30px;
}

.search-box{
background:white;
padding:20px;
border-radius:15px;
box-shadow:0 5px 15px rgba(0,0,0,.08);
margin-bottom:25px;
}

.table-box{
background:white;
padding:20px;
border-radius:15px;
box-shadow:0 5px 15px rgba(0,0,0,.08);
}

</style>

</head>

<body>

<div class="sidebar">

<h2>HireTrack</h2>

<a href="adminDashboard.jsp">🏠 Dashboard</a>

<a href="manageStudent.jsp">🎓 Manage Students</a>

<a href="manageCompanies.jsp">🏢 Manage Companies</a>

<a href="manageJobs.jsp">💼 Manage Jobs</a>

<a href="manageApplications.jsp">📄 Manage Applications</a>

<a href="logout.jsp" class="btn btn-danger"
onclick="return confirm('Are you sure you want to logout?');">
🚪 Logout
</a>

</div>

<div class="navbar">

<h3>Manage Jobs</h3>

<h5>Administrator</h5>

</div>

<div class="main">

<div class="search-box">

<form method="get">

<div class="row">

<div class="col-md-10">

<input
type="text"
name="search"
class="form-control"
placeholder="Search by Job Title, Company Email or Location"
value="<%=search%>">

</div>

<div class="col-md-2">

<input
type="submit"
value="Search"
class="btn btn-primary w-100">

</div>

</div>

</form>

</div>

<div class="table-box">
    <h3 style="color:#2563eb;">All Posted Jobs</h3>

<hr>

<table class="table table-bordered table-hover table-striped">

<tr class="table-primary">

<th>ID</th>
<th>Job Title</th>
<th>Company Email</th>
<th>Location</th>
<th>Salary</th>
<th>Action</th>

</tr>

<%
boolean found=false;

while(rs.next())
{
    found=true;
%>

<tr>

<td><%=rs.getInt("id")%></td>

<td><%=rs.getString("job_title")%></td>

<td><%=rs.getString("company_email")%></td>

<td><%=rs.getString("location")%></td>

<td><%=rs.getString("salary")%></td>

<td>

<a href="deleteJob.jsp?id=<%=rs.getInt("id")%>"
class="btn btn-danger btn-sm"
onclick="return confirm('Are you sure you want to delete this job?');">

Delete

</a>

</td>

</tr>

<%
}

if(!found)
{
%>

<tr>

<td colspan="6" align="center">

No Jobs Found

</td>

</tr>

<%
}
%>

</table>
</div>

<br>

<footer style="
background:#111827;
color:white;
padding:18px;
text-align:center;
border-radius:10px;">

©️ 2026 HireTrack | Manage Jobs

</footer>

</div>

<%
con.close();
%>

</body>
</html>