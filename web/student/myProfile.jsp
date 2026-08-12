<%@page import="java.sql.*"%>
<%@page import="MyPack.DBConnection"%>

<%
String email = (String)session.getAttribute("email");

if(email==null)
{
    response.sendRedirect("../login.jsp");
    return;
}

Connection con = DBConnection.getConnection();

PreparedStatement ps = con.prepareStatement(
"SELECT * FROM student WHERE email=?");

ps.setString(1,email);

ResultSet rs = ps.executeQuery();
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>My Profile</title>
<link href="../css/bootstrap-icons.min.css" rel="stylesheet" type="text/css"/>
<link href="../css/bootstrap.min.css" rel="stylesheet" type="text/css"/>
<style>

*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:Arial;
}

body{
background:#f2f2f2;
}

.container{
width:700px;
margin:40px auto;
background:#fff;
border-radius:10px;
box-shadow:0 0 10px rgba(0,0,0,.2);
overflow:hidden;
}

.header{
background:#007bff;
color:white;
padding:20px;
text-align:center;
font-size:28px;
font-weight:bold;
}

table{
width:100%;
border-collapse:collapse;
}

table tr{
border-bottom:1px solid #ddd;
}

table td{
padding:16px;
font-size:18px;
}

.label{
background:#f8f8f8;
font-weight:bold;
width:220px;
}

.btn{
display:inline-block;
margin:25px;
padding:12px 25px;
background:#007bff;
color:white;
text-decoration:none;
border-radius:5px;
font-size:17px;
}

.btn:hover{
background:#0056b3;
}

</style>

</head>

<body>
<%@include file="navbar.jsp"%>
<div class="main">
<div class="container">

<div class="header">
My Profile
</div>

<%
if(rs.next())
{
%>

<table>

<tr>
<td class="label">Name</td>
<td><%=rs.getString("name")%></td>
</tr>

<tr>
<td class="label">Email</td>
<td><%=rs.getString("email")%></td>
</tr>

<tr>
<td class="label">Mobile</td>
<td><%=rs.getString("mobile")%></td>
</tr>

<tr>
<td class="label">Branch</td>
<td><%=rs.getString("branch")%></td>
</tr>

<tr>
<td class="label">Skills</td>
<td><%=rs.getString("skills")%></td>
</tr>

<tr>
<td class="label">Address</td>
<td><%=rs.getString("address")%></td>
</tr>

</table>


<div style="text-align:center;">
    <a href="editProfile.jsp" class="btn">Edit Profile</a>
<a href="studentDashboard.jsp" class="btn">Back to Dashboard</a>
</div>

<%
}
%>

</div>
</div>
</body>
</html>