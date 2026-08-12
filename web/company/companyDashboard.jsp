<%@page import="java.sql.*"%>
<%@page import="MyPack.DBConnection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
String companyEmail=(String)session.getAttribute("email");

if(companyEmail==null)
{
    response.sendRedirect("../login.jsp");
    return;
}

Connection con=DBConnection.getConnection();

String companyName="";
String industry="";

PreparedStatement psCompany=con.prepareStatement(
"SELECT * FROM company WHERE email=?");

psCompany.setString(1,companyEmail);

ResultSet rsCompany=psCompany.executeQuery();

if(rsCompany.next())
{
    companyName=rsCompany.getString("companyname");
industry=rsCompany.getString("industry");
}



int totalJobs=0;

PreparedStatement psJobs=con.prepareStatement(

"SELECT COUNT(*) FROM jobs WHERE company_email=?"

);

psJobs.setString(1,companyEmail);

ResultSet rsJobs=psJobs.executeQuery();

if(rsJobs.next())
{
    totalJobs=rsJobs.getInt(1);
}


/* ===========================
   Total Applicants
=========================== */

int totalApplicants=0;

PreparedStatement psApplicants=con.prepareStatement(

"SELECT COUNT(*) FROM applications WHERE company_email=?"

);

psApplicants.setString(1,companyEmail);

ResultSet rsApplicants=psApplicants.executeQuery();

if(rsApplicants.next())
{
    totalApplicants=rsApplicants.getInt(1);
}


/* ===========================
   Selected Students
=========================== */

int selectedStudents=0;

PreparedStatement psSelected=con.prepareStatement(

"SELECT COUNT(*) FROM applications WHERE company_email=? AND status='Accepted'"

);

psSelected.setString(1,companyEmail);

ResultSet rsSelected=psSelected.executeQuery();

if(rsSelected.next())
{
    selectedStudents=rsSelected.getInt(1);
}


/* ===========================
   Active Jobs
=========================== */

int activeJobs=0;

PreparedStatement psActive=con.prepareStatement(

"SELECT COUNT(*) FROM jobs WHERE company_email=?"

);

psActive.setString(1,companyEmail);

ResultSet rsActive=psActive.executeQuery();

if(rsActive.next())
{
    activeJobs=rsActive.getInt(1);
}


/* ===========================
   Recent Jobs
=========================== */

PreparedStatement psRecent=con.prepareStatement(

"SELECT * FROM jobs WHERE company_email=? ORDER BY id DESC LIMIT 5"

);

psRecent.setString(1,companyEmail);

ResultSet recentJobs=psRecent.executeQuery();
%>

<!DOCTYPE html>

<html>

<head>

<meta charset="UTF-8">

<title>Company Dashboard</title>

<link href="../css/bootstrap.min.css" rel="stylesheet" type="text/css"/>
<style>

*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:'Segoe UI',sans-serif;
}

body{
background:#eef3f9;
}

/* Sidebar */

.sidebar{
width:250px;
height:100vh;
position:fixed;
left:0;
top:0;
background:linear-gradient(180deg,#0f172a,#1d4ed8);
padding:20px;
overflow:auto;
box-shadow:5px 0 15px rgba(0,0,0,.15);
}

.sidebar h2{
text-align:center;
color:#fff;
margin-bottom:35px;
font-size:32px;
font-weight:bold;
}

.sidebar a{
display:block;
padding:14px 18px;
margin:10px 0;
text-decoration:none;
color:white;
border-radius:12px;
transition:.3s;
font-size:16px;
}

.sidebar a:hover{
background:rgba(255,255,255,.18);
padding-left:25px;
}

/* Navbar */

.navbar{
margin-left:250px;
height:75px;
background:#fff;
display:flex;
justify-content:space-between;
align-items:center;
padding:0 25px;
box-shadow:0 3px 15px rgba(0,0,0,.08);
}

.navbar h3{
margin:0;
color:#0d6efd;
font-weight:bold;
}

/* Main */

.main{
margin-left:250px;
padding:30px;
}

/* Profile Banner */

.company-profile{
background:linear-gradient(135deg,#2563eb,#06b6d4);
color:white;
border-radius:20px;
padding:25px;
display:flex;
align-items:center;
margin-bottom:30px;
box-shadow:0 10px 25px rgba(0,0,0,.15);
}

.company-profile img{
width:90px;
height:90px;
border-radius:50%;
background:#fff;
padding:10px;
margin-right:20px;
}

.company-profile h2{
margin:0;
font-size:30px;
}

.company-profile p{
margin:5px 0;
}

/* Cards */

.card-box{
background:white;
padding:25px;
border-radius:18px;
text-align:center;
box-shadow:0 8px 20px rgba(0,0,0,.08);
transition:.3s;
}

.card-box:hover{
transform:translateY(-8px);
}

.card-box h2{
font-size:40px;
color:#0d6efd;
font-weight:bold;
}

.card-box p{
font-size:18px;
margin-top:10px;
}

</style>

</head>

<body>

<div class="sidebar">

<h2>HireTrack</h2>

<a href="companyDashboard.jsp">🏠 Dashboard</a>

<a href="postjob.jsp">➕ Post Job</a>

<a href="managejobs.jsp">💼 Manage Jobs</a>

<a href="viewapplication.jsp">👥 Applicants</a>

<a href="acceptApplication.jsp">✅ Selected Students</a>


<a href="editprofile.jsp">✏ Edit Profile</a>

<a href="changepassword.jsp">🔑 Change Password</a>

<a href="logout.jsp" class="btn btn-danger"
onclick="return confirm('Are you sure you want to logout?');">
🚪 Logout
</a>

</div>


<div class="navbar">

<h3>Company Dashboard</h3>

<h5>Welcome, <%=companyName%></h5>

</div>


<div class="main">


<div class="company-profile">

<img src="../image/com.jpeg">

<div>

<h2><%=companyName%></h2>

<p><b>Email :</b> <%=companyEmail%></p>

<p><b>Industry :</b> <%=industry%></p>

</div>

</div>


<div class="row g-4">

<div class="col-md-3">

<div class="card-box">

<h2><%=totalJobs%></h2>

<p>Jobs Posted</p>

</div>

</div>


<div class="col-md-3">

<div class="card-box">

<h2><%=totalApplicants%></h2>

<p>Total Applicants</p>

</div>

</div>


<div class="col-md-3">

<div class="card-box">

<h2><%=selectedStudents%></h2>

<p>Selected Students</p>

</div>

</div>


<div class="col-md-3">

<div class="card-box">

<h2><%=activeJobs%></h2>

<p>Active Jobs</p>

</div>

</div>

</div>

<br><br>
<div class="row">

    <!-- Recent Job Posts -->

    <div class="col-md-8">

        <div class="card-box">

            <h4 style="color:#0d6efd;">Recent Job Posts</h4>

            <hr>

            <table class="table table-hover">

                <tr class="table-primary">

                    <th>Job Title</th>
                    <th>Location</th>
                    <th>Salary</th>

                </tr>

                <%
                while(recentJobs.next())
                {
                %>

                <tr>

                    <td><%=recentJobs.getString("job_title")%></td>

                    <td><%=recentJobs.getString("location")%></td>

                    <td><%=recentJobs.getString("salary")%></td>

                </tr>

                <%
                }
                %>

            </table>

        </div>

    </div>


    <!-- Company Profile -->

    <div class="col-md-4">

        <div class="card-box">

            <img src="../image/com.jpeg"
                 width="110"
                 height="110"
                 style="border-radius:50%;margin-bottom:15px;">

            <h3><%=companyName%></h3>

            <p><%=companyEmail%></p>

            <p><%=industry%></p>

            <a href="companyDashboard.jsp"
               class="btn btn-primary">
               View Profile
            </a>

        </div>

    </div>

</div>

<br>

<!-- Notifications -->

<div class="card-box">

<h4 style="color:#0d6efd;">
Recent Applications
</h4>

<hr>

<table class="table table-striped">

<tr class="table-primary">

<th>Student</th>
<th>Job</th>
<th>Status</th>

</tr>

<%
PreparedStatement psNotification=con.prepareStatement(

"SELECT student_name,job_id,status FROM applications WHERE company_email=? ORDER BY id DESC LIMIT 5"

);

psNotification.setString(1,companyEmail);

ResultSet rsNotification=psNotification.executeQuery();

boolean found=false;

while(rsNotification.next())
{
found=true;
%>

<tr>

<td>
<%=rsNotification.getString("student_name")%>
</td>

<td>
Job ID :
<%=rsNotification.getInt("job_id")%>
</td>

<td>

<%

String st=rsNotification.getString("status");

if(st.equalsIgnoreCase("Pending"))
{
%>

<span class="badge bg-warning">
Pending
</span>

<%
}
else if(st.equalsIgnoreCase("Accepted"))
{
%>

<span class="badge bg-success">
Accepted
</span>

<%
}
else
{
%>

<span class="badge bg-danger">
Rejected
</span>

<%
}
%>

</td>

</tr>

<%
}

if(!found)
{
%>

<tr>

<td colspan="3" align="center">

No Applications Found

</td>

</tr>

<%
}
%>

</table>

</div>

<br>

<footer style="background:#0f172a;
color:white;
padding:18px;
text-align:center;
border-radius:12px;">

©️ 2026 HireTrack | Company Dashboard

</footer>

</div>

</body>

</html>