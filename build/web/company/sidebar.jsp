<%@ page contentType="text/html;charset=UTF-8"%>

      <link href="../css/bootstrap-icons.min.css" rel="stylesheet" type="text/css"/>
      <link href="../css/bootstrap.min.css" rel="stylesheet" type="text/css"/>
<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial,Helvetica,sans-serif;
}

body{
    background:#f4f6f9;
}

.sidebar{
    position:fixed;
    top:0;
    left:0;
    width:260px;
    height:100vh;
    background:linear-gradient(180deg,#1428a0,#0b0b72);
    padding-top:20px;
}

.logo{
    text-align:center;
    color:#fff;
    font-size:40px;
    font-weight:bold;
    margin-bottom:40px;
}

.sidebar a{
    display:block;
    color:#fff;
    text-decoration:none;
    padding:16px 28px;
    font-size:19px;
    transition:.3s;
}

.sidebar a i{
    width:35px;
}

.sidebar a:hover{
    background:rgba(255,255,255,.15);
    padding-left:40px;
}

.logout{
    margin:30px 20px;
    text-align:center;
    background:#d62828;
    border-radius:12px;
}

.logout:hover{
    background:#b00020!important;
}

.content{
    margin-left:260px;
    padding:30px;
}

</style>

<div class="sidebar">

<div class="logo">
HireTrack
</div>

<a href="companyDashboard.jsp">
<i class="fa-solid fa-house"></i>
Dashboard
</a>

<a href="postjob.jsp">
<i class="fa-solid fa-plus"></i>
Post Job
</a>

<a href="managejobs.jsp">
<i class="fa-solid fa-briefcase"></i>
Manage Jobs
</a>

<a href="viewapplication.jsp">
<i class="fa-solid fa-users"></i>
Applicants
</a>

<a href="acceptApplication.jsp">
<i class="fa-solid fa-user-check"></i>
Selected Students
</a>

<a href="editProfile.jsp">
<i class="fa-solid fa-user-pen"></i>
Edit Profile
</a>

<a href="changepassword.jsp">
<i class="fa-solid fa-key"></i>
Change Password
</a>

<a href="logout.jsp" class="btn btn-danger">
<i class="fa-solid fa-right-from-bracket"></i>
Logout
</a>

</div>