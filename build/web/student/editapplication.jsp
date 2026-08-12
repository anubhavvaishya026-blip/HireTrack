<%@page import="java.sql.*"%>
<%@page import="MyPack.DBConnection"%>

<%
String email=(String)session.getAttribute("email");

if(email==null)
{
    response.sendRedirect("../login.jsp");
    return;
}

int id=Integer.parseInt(request.getParameter("id"));

Connection con=DBConnection.getConnection();

PreparedStatement ps=con.prepareStatement(
"SELECT * FROM applications WHERE id=? AND student_email=?");

ps.setInt(1,id);
ps.setString(2,email);

ResultSet rs=ps.executeQuery();

if(!rs.next())
{
    out.println("Application Not Found");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>

<title>Edit Application</title>

<style>

body{
font-family:Arial;
background:#f2f2f2;
}

.box{
width:600px;
margin:40px auto;
background:white;
padding:25px;
border-radius:10px;
box-shadow:0 0 10px gray;
}

h2{
text-align:center;
color:#0d6efd;
}

label{
font-weight:bold;
display:block;
margin-top:15px;
}

input,textarea{
width:100%;
padding:10px;
margin-top:5px;
font-size:16px;
}

textarea{
height:100px;
resize:none;
}

button{
margin-top:20px;
width:100%;
padding:12px;
background:#0d6efd;
color:white;
border:none;
font-size:17px;
cursor:pointer;
border-radius:5px;
}

button:hover{
background:#084298;
}

</style>

</head>

<body>

<div class="box">

<h2>Edit Application</h2>

<form action="updateapplication.jsp" method="post">

<input type="hidden" name="id" value="<%=rs.getInt("id")%>">

<label>Skills</label>

<input type="text" name="skills"
value="<%=rs.getString("skills")%>" required>

<label>Address</label>

<textarea name="address" required><%=rs.getString("address")%></textarea>

<label>Cover Letter</label>

<textarea name="cover_letter" required><%=rs.getString("cover_letter")%></textarea>

<button type="submit">
Update Application
</button>

</form>

</div>

</body>
</html>