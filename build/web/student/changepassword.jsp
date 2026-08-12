<%@page import="java.sql.*"%>
<%@page import="MyPack.DBConnection"%>

<%
String msg="";

String eid=(String)session.getAttribute("uid");

if(eid==null)
{
    response.sendRedirect("../login.jsp");
    return;
}

if(request.getParameter("btnsave")!=null)
{
    String oldPassword=request.getParameter("oldPassword");
    String newPassword=request.getParameter("newPassword");
    String confirmPassword=request.getParameter("confirmPassword");

    if(newPassword.equals(confirmPassword))
    {
        try
        {
            Connection con=DBConnection.getConnection();

            PreparedStatement ps=con.prepareStatement(
"UPDATE login SET password=? WHERE email=? AND password=?");

ps.setString(1,newPassword);
ps.setString(2,eid);
ps.setString(3,oldPassword);

int i=ps.executeUpdate();

if(i>0)
{
    PreparedStatement ps2=con.prepareStatement(
    "UPDATE student SET password=? WHERE email=?");

    ps2.setString(1,newPassword);
    ps2.setString(2,eid);

    ps2.executeUpdate();

    msg="Password Changed Successfully";
}
else
{
    msg="Current Password is Incorrect";
}

        }
        catch(Exception e)
        {
            msg=e.getMessage();
        }
    }
    else
    {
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
    background:#f4f7fb;
}

.password-container{
    width:450px;
    margin:80px auto;
    background:#fff;
    padding:30px;
    border-radius:12px;
    box-shadow:0 0 10px rgba(0,0,0,0.2);
}

h2{
    text-align:center;
    margin-bottom:25px;
    color:#0d6efd;
}

</style>

</head>

<body>
<%@include file="navbar.jsp"%>
<div class="main">
<div class="password-container">

<h2>Change Password</h2>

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

<input type="submit" name="btnsave" value="Change Password" class="btn btn-primary w-100">

<br><br>

<center>
<font color="red"><%=msg%></font>
</center>

</form>

</div>
</div>
</body>
</html>