<%@page import="java.sql.*"%>
<%@page import="MyPack.DBConnection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
String email=(String)session.getAttribute("email");

if(email==null)
{
    response.sendRedirect("../login.jsp");
    return;
}

Connection con=DBConnection.getConnection();

/* Student Profile */

String name="";
String branch="";
String studentEmail="";

PreparedStatement ps=con.prepareStatement(
"SELECT * FROM student WHERE email=?");

ps.setString(1,email);

ResultSet rs=ps.executeQuery();

if(rs.next())
{
    name=rs.getString("name");
    branch=rs.getString("branch");
    studentEmail=rs.getString("email");
}

/* Available Jobs */

int totalJobs=0;

PreparedStatement ps1=con.prepareStatement(
"SELECT COUNT(*) FROM jobs");

ResultSet rs1=ps1.executeQuery();

if(rs1.next())
{
    totalJobs=rs1.getInt(1);
}

/* Applied Jobs */

int appliedJobs=0;

PreparedStatement ps2=con.prepareStatement(
"SELECT COUNT(*) FROM applications WHERE student_email=?");

ps2.setString(1,email);

ResultSet rs2=ps2.executeQuery();

if(rs2.next())
{
    appliedJobs=rs2.getInt(1);
}

/* Selected Jobs */

int selectedJobs=0;

PreparedStatement ps3=con.prepareStatement(
"SELECT COUNT(*) FROM applications WHERE student_email=? AND status='Accepted'");

ps3.setString(1,email);

ResultSet rs3=ps3.executeQuery();

if(rs3.next())
{
    selectedJobs=rs3.getInt(1);
}

/* Companies */

int companies=0;

PreparedStatement ps4=con.prepareStatement(
"SELECT COUNT(*) FROM company");

ResultSet rs4=ps4.executeQuery();

if(rs4.next())
{
    companies=rs4.getInt(1);
}
%>
<!DOCTYPE html>
<html>
<head>

<title>Student Dashboard</title>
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
}

.sidebar h2{
color:#fff;
text-align:center;
margin-bottom:35px;
font-size:30px;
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
background:rgba(255,255,255,.15);
padding-left:25px;
}

/* Navbar */

.navbar{
margin-left:250px;
background:#fff;
height:70px;
display:flex;
align-items:center;
justify-content:space-between;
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

/* Profile */

.profile-card{
background:linear-gradient(135deg,#2563eb,#06b6d4);
color:white;
padding:25px;
border-radius:18px;
display:flex;
align-items:center;
margin-bottom:30px;
box-shadow:0 8px 25px rgba(0,0,0,.15);
}

.profile-card img{
width:90px;
height:90px;
border-radius:50%;
background:white;
padding:10px;
margin-right:20px;
}

.profile-card h2{
margin:0;
}

.profile-card p{
margin:5px 0;
}

/* Cards */

.card-box{
background:white;
border-radius:15px;
padding:25px;
text-align:center;
box-shadow:0 8px 20px rgba(0,0,0,.08);
transition:.3s;
}

.card-box:hover{
transform:translateY(-8px);
}

.card-box h2{
font-size:42px;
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

<a href="studentDashboard.jsp">🏠 Dashboard</a>

<a href="jobs.jsp">💼 Jobs</a>

<a href="viewapplication.jsp">📄 My Applications</a>

<a href="myProfile.jsp">👤 My Profile</a>

<a href="editProfile.jsp">✏ Edit Profile</a>

<a href="changepassword.jsp">🔑 Change Password</a>

<a href="logout.jsp" class="btn btn-danger"
onclick="return confirm('Logout?')">
🚪 Logout
</a>

</div>


<div class="navbar">

<h3>Student Dashboard</h3>

<h5>Welcome, <%=name%></h5>

</div>


<div class="main">


<div class="profile-card">

<img src="../image/stuuu.jpeg">

<div>

<h2><%=name%></h2>

<p><b>Email :</b> <%=studentEmail%></p>

<p><b>Branch :</b> <%=branch%></p>

</div>

</div>


<div class="row g-4">

<div class="col-md-3">

<div class="card-box">

<h2><%=totalJobs%></h2>

<p>Available Jobs</p>

</div>

</div>

<div class="col-md-3">

<div class="card-box">

<h2><%=appliedJobs%></h2>

<p>Applied Jobs</p>

</div>

</div>

<div class="col-md-3">

<div class="card-box">

<h2><%=selectedJobs%></h2>

<p>Selected Jobs</p>

</div>

</div>

<div class="col-md-3">

<div class="card-box">

<h2><%=companies%></h2>

<p>Companies</p>

</div>

</div>

</div>

<br><br>

<div class="row">

    <!-- Latest Jobs -->
    <div class="col-md-8">

        <div class="card-box">

            <h4 style="margin-bottom:20px;color:#0d6efd;">
                Latest Jobs
            </h4>

            <table class="table table-hover">

                <tr class="table-primary">
                    <th>Job Title</th>
                    <th>Company</th>
                    <th>Location</th>
                </tr>

                <%
                PreparedStatement psLatest=con.prepareStatement(
                "SELECT * FROM jobs ORDER BY id DESC LIMIT 5");

                ResultSet latest=psLatest.executeQuery();

                while(latest.next())
                {
                %>

                <tr>

                    <td><%=latest.getString("job_title")%></td>

                    <td><%=latest.getString("company_name")%></td>

                    <td><%=latest.getString("location")%></td>

                </tr>

                <%
                }
                %>

            </table>

        </div>

    </div>


    <!-- Notifications -->

    <div class="col-md-4">

        <div class="card-box">

            <h4 style="color:#0d6efd;">
                Notifications
            </h4>

            <hr>

            <%
            PreparedStatement psNoti=con.prepareStatement(

            "SELECT status FROM applications WHERE student_email=? ORDER BY id DESC LIMIT 5"

            );

            psNoti.setString(1,email);

            ResultSet rsNoti=psNoti.executeQuery();

            boolean found=false;

            while(rsNoti.next())
            {
                found=true;
            %>

            <p>

                Application Status :
                <b><%=rsNoti.getString("status")%></b>

            </p>

            <%

            }

            if(!found)
            {
            %>

            <p>No Notifications</p>

            <%

            }

            %>

        </div>

    </div>

</div>

<br>


<footer style="background:#0f172a;
color:white;
padding:18px;
text-align:center;
border-radius:12px;">

©️ 2026 HireTrack | Student Dashboard

</footer>

</div>

</body>
</html>