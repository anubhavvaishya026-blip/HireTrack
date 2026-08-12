<%@page import="java.sql.*"%>

<%@page import="MyPack.DBConnection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
String msg="";

if(request.getMethod().equalsIgnoreCase("POST"))
{
    String email=request.getParameter("email");
    String password=request.getParameter("password");

    try
    {
        Connection con=DBConnection.getConnection();

        PreparedStatement ps=con.prepareStatement(
        "SELECT * FROM login WHERE email=? AND password=? AND role='admin'");

        ps.setString(1,email);
        ps.setString(2,password);

        ResultSet rs=ps.executeQuery();

        if(rs.next())
        {
            session.setAttribute("uid",email);
            session.setAttribute("email",email);
            session.setAttribute("role","admin");

            response.sendRedirect("adminDashboard.jsp");
            return;
        }
        else
        {
            msg="Invalid Admin Email or Password";
        }

        con.close();
    }
    catch(Exception e)
    {
        msg=e.getMessage();
    }
}
%>

<!DOCTYPE html>

<html>

<head>

<meta charset="UTF-8">

<title>Admin Login | HireTrack</title>

<style>

*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:'Segoe UI',sans-serif;
}

body{

height:100vh;
display:flex;
justify-content:center;
align-items:center;
background:linear-gradient(135deg,#0f172a,#2563eb);

}

.login-box{

width:430px;
background:white;
padding:40px;
border-radius:18px;
box-shadow:0 15px 35px rgba(0,0,0,.30);

}

.logo{

font-size:45px;
text-align:center;
margin-bottom:10px;

}

h2{

text-align:center;
color:#0f172a;
margin-bottom:5px;

}

p{

text-align:center;
color:gray;
margin-bottom:30px;

}

label{

display:block;
font-weight:bold;
margin-top:15px;

}

input{

width:100%;
height:48px;
padding:12px;
margin-top:6px;
border:1px solid #ccc;
border-radius:10px;
font-size:15px;
outline:none;
transition:.3s;

}

input:focus{

border-color:#2563eb;
box-shadow:0 0 10px rgba(37,99,235,.25);

}

button{

width:100%;
height:50px;
margin-top:25px;
border:none;
border-radius:10px;
background:#0f172a;
color:white;
font-size:17px;
font-weight:bold;
cursor:pointer;
transition:.3s;

}

button:hover{

background:#2563eb;

}

.error{

margin-top:20px;
text-align:center;
color:red;
font-weight:bold;

}

.back{

margin-top:25px;
text-align:center;

}

.back a{

text-decoration:none;
color:#2563eb;
font-weight:bold;

}

</style>

</head>

<body>

<div class="login-box">

<div class="logo">
👨‍💼
</div>

<h2>Administrator Login</h2>

<p>HireTrack Admin Panel</p>

<form method="post">

<label>Admin Email</label>

<input
type="email"
name="email"
placeholder="Enter Admin Email"
required>

<label>Password</label>

<input
type="password"
name="password"
placeholder="Enter Password"
required>

<button type="submit">
Login
</button>

</form>

<div class="error">

<%=msg%>

</div>

<div class="back">

<a href="../login.jsp">
← Back to Main Login
</a>

</div>

</div>

</body>

</html>