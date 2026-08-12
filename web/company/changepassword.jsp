<%@ page import="java.sql.*" %>
<%@ page import="MyPack.DBConnection" %>

<%
String msg = "";

Object obj = session.getAttribute("email");

if(obj == null){
    response.sendRedirect("../login.jsp");
    return;
}

String email = obj.toString();

if("POST".equalsIgnoreCase(request.getMethod())){

    String oldPassword = request.getParameter("oldPassword");
    String newPassword = request.getParameter("newPassword");
    String confirmPassword = request.getParameter("confirmPassword");

    if(newPassword.equals(confirmPassword))
    {
        try{

            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
"UPDATE login SET password=? WHERE email=? AND password=?");

ps.setString(1,newPassword);
ps.setString(2,email);
ps.setString(3,oldPassword);

int x = ps.executeUpdate();

if(x > 0)
{
    // Company table me bhi password update karo
    PreparedStatement ps2 = con.prepareStatement(
    "UPDATE company SET password=? WHERE email=?");

    ps2.setString(1,newPassword);
    ps2.setString(2,email);

    ps2.executeUpdate();

    session.invalidate();

    response.sendRedirect("../login.jsp?msg=success");
    return;
}
else
{
    msg = "Current Password is Incorrect";
}

        }catch(Exception e){
            msg=e.getMessage();
        }
    }
    else{
        msg="New Password and Confirm Password do not match";
    }
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Change Password</title>

<link href="../css/bootstrap.min.css" rel="stylesheet">

<style>
body{
    background:#f5f5f5;
}
.box{
    width:420px;
    margin:80px auto;
    background:#fff;
    padding:30px;
    border-radius:10px;
    box-shadow:0 0 10px #ccc;
}
</style>

</head>

<body>
<%@include file="sidebar.jsp"%>
<div class="content">
<div class="box">

<h2 align="center">Change Password</h2>

<form method="post">

<div class="mb-3">
<label>Current Password</label>
<input type="password" name="oldPassword" class="form-control" required>
</div>

<div class="mb-3">
<label>New Password</label>
<input type="password" name="newPassword" class="form-control" required>
</div>

<div class="mb-3">
<label>Confirm Password</label>
<input type="password" name="confirmPassword" class="form-control" required>
</div>

<input type="submit" value="Change Password" class="btn btn-primary w-100">

</form>

<br>

<center style="color:red;">
<%=msg%>
</center>
</div>
</div>

</body>
</html>