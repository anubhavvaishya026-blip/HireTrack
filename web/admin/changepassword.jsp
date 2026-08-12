<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

<title>Admin Change Password | HireTrack</title>

<link href="../css/bootstrap.min.css" rel="stylesheet" type="text/css"/>

<style>

body{
    background:#f4f7fb;
    font-family:'Segoe UI',sans-serif;
}

.password-box{
    width:500px;
    margin:70px auto;
    background:#fff;
    border-radius:15px;
    box-shadow:0 5px 20px rgba(0,0,0,.15);
    overflow:hidden;
}

.header{
    background:linear-gradient(135deg,#0d6efd,#6610f2);
    color:#fff;
    text-align:center;
    padding:25px;
}

.form-area{
    padding:30px;
}

.form-label{
    font-weight:600;
}

.btn-update{
    width:100%;
    background:#0d6efd;
    color:#fff;
    padding:12px;
    border:none;
    border-radius:8px;
    font-size:17px;
}

.btn-update:hover{
    background:#084298;
}

.back-btn{
    width:100%;
    margin-top:10px;
}

</style>

</head>

<body>

<div class="password-box">

<div class="header">
<h2>🔑 Change Password</h2>
<p>Update your admin account password</p>
</div>

<div class="form-area">

<form action="AdminChangePasswordServlet" method="post">

<div class="mb-3">
<label class="form-label">Current Password</label>
<input type="password"
name="currentPassword"
class="form-control"
placeholder="Enter Current Password"
required>
</div>

<div class="mb-3">
<label class="form-label">New Password</label>
<input type="password"
name="newPassword"
class="form-control"
placeholder="Enter New Password"
required>
</div>

<div class="mb-3">
<label class="form-label">Confirm New Password</label>
<input type="password"
name="confirmPassword"
class="form-control"
placeholder="Confirm New Password"
required>
</div>

<button type="submit" class="btn-update">
Update Password
</button>

<a href="adminDashboard.jsp" class="btn btn-secondary back-btn">
Back to Dashboard
</a>

</form>

</div>

</div>

</body>
</html>