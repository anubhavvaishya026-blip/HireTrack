<%@page import="java.sql.*"%>
<%@page import="MyPack.DBConnection"%>

<%
String email=(String)session.getAttribute("email");

if(email==null)
{
    response.sendRedirect("../login.jsp");
    return;
}

Connection con=DBConnection.getConnection();

PreparedStatement ps=con.prepareStatement("SELECT * FROM student WHERE email=?");
ps.setString(1,email);

ResultSet rs=ps.executeQuery();

if(!rs.next())
{
    out.println("Student Not Found");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Profile</title>
<link href="../css/bootstrap-icons.min.css" rel="stylesheet" type="text/css"/>
<link href="../css/bootstrap.min.css" rel="stylesheet" type="text/css"/>
<style>

*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:Arial,sans-serif;
}

body{
background:#eef2f7;
}

.container{
width:500px;
margin:40px auto;
background:#fff;
padding:30px;
border-radius:12px;
box-shadow:0 0 15px rgba(0,0,0,0.2);
}

.container h2{
text-align:center;
margin-bottom:25px;
color:#0d6efd;
}

label{
display:block;
margin-top:15px;
margin-bottom:6px;
font-weight:bold;
}

input[type=text],
input[type=email],
textarea{
width:100%;
padding:12px;
border:1px solid #ccc;
border-radius:6px;
font-size:15px;
outline:none;
}

input[readonly]{
background:#f1f1f1;
cursor:not-allowed;
}

textarea{
resize:none;
height:90px;
}

.btn{
width:100%;
padding:12px;
margin-top:20px;
background:#0d6efd;
color:white;
border:none;
border-radius:6px;
font-size:17px;
cursor:pointer;
}

.btn:hover{
background:#0b5ed7;
}

.back{
display:block;
text-align:center;
margin-top:15px;
text-decoration:none;
color:#0d6efd;
font-weight:bold;
}

.back:hover{
text-decoration:underline;
}

</style>

</head>

<body>
<%@include file="navbar.jsp"%>
<div class="main">
<div class="container">

<h2>Edit Profile</h2>

<form action="updateprofile.jsp" method="post">

<label>Name</label>
<input type="text" name="name" value="<%=rs.getString("name")%>" required>

<label>Email</label>
<input type="email" value="<%=rs.getString("email")%>" readonly>

<label>Mobile</label>
<input type="text" name="mobile" value="<%=rs.getString("mobile")%>" required>

<label>Branch</label>
<input type="text" name="branch" value="<%=rs.getString("branch")%>" required>

<label>Skills</label>
<input type="text" name="skills" value="<%=rs.getString("skills")%>" required>

<label>Address</label>
<textarea name="address" required><%=rs.getString("address")%></textarea>

<input type="submit" value="Update Profile" class="btn">

</form>

<a href="myProfile.jsp" class="back">? Back to My Profile</a>

</div>
</div>
</body>
</html>