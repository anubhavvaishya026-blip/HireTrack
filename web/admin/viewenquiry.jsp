<%@page import="java.sql.*"%>
<%@page import="MyPack.DBConnection"%>

<%

Connection con=DBConnection.getConnection();

PreparedStatement ps=con.prepareStatement(
"select * from contact order by id desc");

ResultSet rs=ps.executeQuery();

%>

<!DOCTYPE html>

<html>

<head>

<title>View Enquiry</title>

<style>

table{

width:100%;

border-collapse:collapse;

}

th{

background:#0d6efd;

color:white;

padding:10px;

}

td{

padding:10px;

border:1px solid #ddd;

text-align:center;

}

</style>

</head>

<body>

<h2 align="center">View Enquiry</h2>

<table>

<tr>

<th>ID</th>

<th>Name</th>

<th>Mobile</th>

<th>Email</th>

<th>Role</th>

<th>Message</th>

<th>Date</th>

</tr>

<%

while(rs.next())

{

%>

<tr>

<td><%=rs.getInt("id")%></td>

<td><%=rs.getString("name")%></td>

<td><%=rs.getString("mobile")%></td>

<td><%=rs.getString("email")%></td>

<td><%=rs.getString("role")%></td>

<td><%=rs.getString("message")%></td>

<td><%=rs.getString("contact_date")%></td>

</tr>

<%

}

%>

</table>

</body>

</html>