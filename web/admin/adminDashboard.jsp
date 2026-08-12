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

int totalStudents=0;

PreparedStatement psStudent=con.prepareStatement(
"SELECT COUNT(*) FROM student");

ResultSet rsStudent=psStudent.executeQuery();

if(rsStudent.next())
{
    totalStudents=rsStudent.getInt(1);
}


/* ===========================
   Total Companies
=========================== */

int totalCompanies=0;

PreparedStatement psCompany=con.prepareStatement(
"SELECT COUNT(*) FROM company");

ResultSet rsCompany=psCompany.executeQuery();

if(rsCompany.next())
{
    totalCompanies=rsCompany.getInt(1);
}



int totalJobs=0;

PreparedStatement psJobs=con.prepareStatement(
"SELECT COUNT(*) FROM jobs");

ResultSet rsJobs=psJobs.executeQuery();

if(rsJobs.next())
{
    totalJobs=rsJobs.getInt(1);
}

int totalApplications=0;

PreparedStatement psApplication=con.prepareStatement(
"SELECT COUNT(*) FROM applications");

ResultSet rsApplication=psApplication.executeQuery();

if(rsApplication.next())
{
    totalApplications=rsApplication.getInt(1);
}


int selectedStudents=0;

PreparedStatement psSelected=con.prepareStatement(
"SELECT COUNT(*) FROM applications WHERE status='Accepted'");

ResultSet rsSelected=psSelected.executeQuery();

if(rsSelected.next())
{
    selectedStudents=rsSelected.getInt(1);
}


int pendingApplications=0;

PreparedStatement psPending=con.prepareStatement(
"SELECT COUNT(*) FROM applications WHERE status='Pending'");

ResultSet rsPending=psPending.executeQuery();

if(rsPending.next())
{
    pendingApplications=rsPending.getInt(1);
}


/* Latest Students */

PreparedStatement psLatestStudents=con.prepareStatement(
"SELECT * FROM student ORDER BY id DESC LIMIT 5");

ResultSet latestStudents=psLatestStudents.executeQuery();


/* Latest Companies */

PreparedStatement psLatestCompanies=con.prepareStatement(
"SELECT * FROM company ORDER BY id DESC LIMIT 5");

ResultSet latestCompanies=psLatestCompanies.executeQuery();


/* Latest Jobs */

PreparedStatement psLatestJobs=con.prepareStatement(
"SELECT * FROM jobs ORDER BY id DESC LIMIT 5");

ResultSet latestJobs=psLatestJobs.executeQuery();

%>

<!DOCTYPE html>

<html>

<head>

<meta charset="UTF-8">

<title>Admin Dashboard | HireTrack</title>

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
font-weight:bold;
}

.sidebar a{
display:block;
padding:14px;
margin:10px 0;
color:white;
text-decoration:none;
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

.navbar h3{
margin:0;
color:#2563eb;
font-weight:bold;
}

/* Main */

.main{
margin-left:250px;
padding:30px;
}

/* Welcome */

.banner{
background:linear-gradient(135deg,#2563eb,#06b6d4);
color:white;
padding:30px;
border-radius:18px;
margin-bottom:30px;
box-shadow:0 10px 20px rgba(0,0,0,.15);
}

.banner h2{
margin-bottom:10px;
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
color:#2563eb;
font-weight:bold;
}

.card-box p{
font-size:18px;
margin-top:10px;
}

</style>
<link href="../css/bootstrap.min.css" rel="stylesheet" type="text/css"/>
<link href="../css/bootstrap-icons.min.css" rel="stylesheet" type="text/css"/>
</head>

<body>

<div class="sidebar">

<h2>HireTrack</h2>

<a href="adminDashboard.jsp">🏠 Dashboard</a>

<a href="manageStudent.jsp">🎓 Manage Students</a>

<a href="manageCompanies.jsp">🏢 Manage Companies</a>

<a href="manageJobs.jsp">💼 Manage Jobs</a>

<a href="manageApplications.jsp">📄 Manage Applications</a>

<a href="viewenquiry.jsp"><i class="bi bi-eye-fill"></i>View Enquiry</a>

<a href="logout.jsp" class="btn btn-danger"
onclick="return confirm('Are you sure you want to logout?');">
🚪 Logout
</a>

</div>

<div class="navbar">

<h3>Administrator Dashboard</h3>

<h5>Welcome Admin</h5>

</div>

<div class="main">

<div class="banner">

<h2>Welcome Administrator 👋</h2>

<p>
Manage students, companies, jobs and applications from one place.
</p>

</div>
    <!-- Dashboard Cards -->

<div class="row g-4">

    <div class="col-md-4">

        <div class="card-box">

            <h2><%=totalStudents%></h2>

            <p>🎓 Total Students</p>

        </div>

    </div>


    <div class="col-md-4">

        <div class="card-box">

            <h2><%=totalCompanies%></h2>

            <p>🏢 Total Companies</p>

        </div>

    </div>


    <div class="col-md-4">

        <div class="card-box">

            <h2><%=totalJobs%></h2>

            <p>💼 Total Jobs</p>

        </div>

    </div>

</div>

<br>

<div class="row g-4">

    <div class="col-md-4">

        <div class="card-box">

            <h2><%=totalApplications%></h2>

            <p>📄 Total Applications</p>

        </div>

    </div>


    <div class="col-md-4">

        <div class="card-box">

            <h2><%=selectedStudents%></h2>

            <p>✅ Selected Students</p>

        </div>

    </div>


    <div class="col-md-4">

        <div class="card-box">

            <h2><%=pendingApplications%></h2>

            <p>⏳ Pending Applications</p>

        </div>

    </div>

</div>

<br><br>

<!-- Quick Information -->

<div class="card-box">

<h3 style="color:#2563eb;">
📊 System Overview
</h3>

<hr>

<div class="row text-center">

<div class="col-md-3">

<h4><%=totalStudents%></h4>

<p>Registered Students</p>

</div>

<div class="col-md-3">

<h4><%=totalCompanies%></h4>

<p>Registered Companies</p>

</div>

<div class="col-md-3">

<h4><%=totalJobs%></h4>

<p>Jobs Available</p>

</div>

<div class="col-md-3">

<h4><%=totalApplications%></h4>

<p>Applications Submitted</p>

</div>

</div>

</div>

<br>
<!-- Latest Data -->

<div class="row">

    <!-- Latest Students -->

    <div class="col-md-4">

        <div class="card-box">

            <h4 style="color:#2563eb;">🎓 Latest Students</h4>

            <hr>

            <table class="table table-bordered table-hover">

                <tr class="table-primary">
                    <th>Name</th>
                    <th>Branch</th>
                </tr>

                <%
                boolean studentFound=false;

                while(latestStudents.next())
                {
                    studentFound=true;
                %>

                <tr>
                    <td><%=latestStudents.getString("name")%></td>
                    <td><%=latestStudents.getString("branch")%></td>
                </tr>

                <%
                }

                if(!studentFound)
                {
                %>

                <tr>
                    <td colspan="2" align="center">
                        No Student Found
                    </td>
                </tr>

                <%
                }
                %>

            </table>

        </div>

    </div>


    <!-- Latest Companies -->

    <div class="col-md-4">

        <div class="card-box">

            <h4 style="color:#2563eb;">🏢 Latest Companies</h4>

            <hr>

            <table class="table table-bordered table-hover">

                <tr class="table-primary">
                    <th>Company</th>
                    <th>Industry</th>
                </tr>

                <%
                boolean companyFound=false;

                while(latestCompanies.next())
                {
                    companyFound=true;
                %>

                <tr>
                    <td><%=latestCompanies.getString("companyname")%></td>
                    <td><%=latestCompanies.getString("industry")%></td>
                </tr>

                <%
                }

                if(!companyFound)
                {
                %>

                <tr>
                    <td colspan="2" align="center">
                        No Company Found
                    </td>
                </tr>

                <%
                }
                %>

            </table>

        </div>

    </div>


    <!-- Latest Jobs -->

    <div class="col-md-4">

        <div class="card-box">

            <h4 style="color:#2563eb;">💼 Latest Jobs</h4>

            <hr>

            <table class="table table-bordered table-hover">

                <tr class="table-primary">
                    <th>Title</th>
                    <th>Location</th>
                </tr>

                <%
                boolean jobFound=false;

                while(latestJobs.next())
                {
                    jobFound=true;
                %>

                <tr>
                    <td><%=latestJobs.getString("job_title")%></td>
                    <td><%=latestJobs.getString("location")%></td>
                </tr>

                <%
                }

                if(!jobFound)
                {
                %>

                <tr>
                    <td colspan="2" align="center">
                        No Job Found
                    </td>
                </tr>

                <%
                }
                %>
            </table>

        </div>

    </div>

</div>

<br><br>

<!-- Footer -->

<footer style="
background:#111827;
color:white;
padding:18px;
text-align:center;
border-radius:12px;
">

©️ 2026 HireTrack | Admin Dashboard

</footer>

</div>

<%
con.close();
%>

</body>
</html>