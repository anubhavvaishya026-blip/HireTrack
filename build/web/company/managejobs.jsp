<%@page import="java.sql.*"%>
<%@page import="MyPack.DBConnection"%>

<%
String companyEmail=(String)session.getAttribute("email");

if(companyEmail==null)
{
    response.sendRedirect("../login.jsp");
    return;
}

Connection con=DBConnection.getConnection();

PreparedStatement ps=con.prepareStatement(
"SELECT * FROM jobs WHERE company_email=? ORDER BY id DESC");

ps.setString(1,companyEmail);

ResultSet rs=ps.executeQuery();
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Manage Jobs</title>

<style>

body{
    margin:0;
    font-family:Arial;
    background:#f4f6f9;
}

.container{
    width:95%;
    margin:auto;
    margin-top:30px;
}

h2{
    color:#007bff;
    text-align:center;
}

table{
    width:100%;
    border-collapse:collapse;
    background:white;
    box-shadow:0 0 10px rgba(0,0,0,.2);
}

th{
    background:#007bff;
    color:white;
    padding:12px;
}

td{
    padding:12px;
    text-align:center;
    border-bottom:1px solid #ddd;
}

tr:hover{
    background:#f1f1f1;
}

.delete{
    background:red;
    color:white;
    text-decoration:none;
    padding:8px 15px;
    border-radius:5px;
}

.delete:hover{
    background:darkred;
}

.back{
    display:inline-block;
    margin-bottom:20px;
    background:#28a745;
    color:white;
    padding:10px 18px;
    text-decoration:none;
    border-radius:5px;
}

.back:hover{
    background:#218838;
}
.edit{
    background:#28a745;
    color:white;
    text-decoration:none;
    padding:8px 15px;
    border-radius:5px;
}

.edit:hover{
    background:#218838;
}

</style>

</head>

<body>
<%@include file="sidebar.jsp"%>
<div class="content">
<div class="container">

<a href="companyDashboard.jsp" class="back">? Dashboard</a>

<h2>Manage Jobs</h2>

<table>

<tr>
<th>ID</th>
<th>Job Title</th>
<th>Location</th>
<th>Salary</th>
<th>Last Date</th>
<th>Delete</th>
</tr>

<%
while(rs.next())
{
%>

<tr>

<td><%=rs.getInt("id")%></td>

<td><%=rs.getString("job_title")%></td>

<td><%=rs.getString("location")%></td>

<td><%=rs.getString("salary")%></td>

<td><%=rs.getString("last_date")%></td>

<td>

<a class="edit"
href="editjob.jsp?id=<%=rs.getInt("id")%>">
Edit
</a>

&nbsp;

<a class="delete"
href="deletejob.jsp?id=<%=rs.getInt("id")%>"
onclick="return confirm('Delete this Job?')">
Delete
</a>

</td>

</tr>

<%
}
%>

</table>

</div>
</div>
</body>
</html>