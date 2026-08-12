<%@ page import="java.sql.*" %>
<%@ page import="MyPack.DBConnection" %>
<%
String msg = request.getParameter("msg");

if("success".equals(msg))
{
%>

<script>
alert("Password Changed Successfully. Please Login Again.");
</script>

<%
}
%>
<%
if(request.getMethod().equalsIgnoreCase("POST"))
{
    String email = request.getParameter("email");
    String password = request.getParameter("password");
    String role = request.getParameter("role");

    Connection con = DBConnection.getConnection();

    // YAHAN SE YE CODE PASTE KARO

    PreparedStatement ps = con.prepareStatement(
        "SELECT * FROM login WHERE email=? AND password=? AND role=?");

    ps.setString(1, email);
    ps.setString(2, password);
    ps.setString(3, role);
    
    ResultSet rs = ps.executeQuery();

    if(rs.next())
    {
     

        session.setAttribute("uid", email);
        session.setAttribute("email", email);
        session.setAttribute("role", role);

        if(role.equals("student"))
{
    response.sendRedirect(request.getContextPath()+"/student/studentDashboard.jsp");
    return;
}
else if(role.equals("company"))
{
    response.sendRedirect(request.getContextPath()+"/company/companyDashboard.jsp");
    return;
}

    }
    else
    {
        out.println("<script>alert('Invalid Email or Password');</script>");
    }

    con.close();
}
%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>HireTrack | Login</title>

<style>
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial,sans-serif;
}

body{
    background:linear-gradient(135deg,#007bff,#00c6ff);
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
}

.login-box{
    width:430px;
    background:#ffffff;
    border-radius:20px;
    padding:40px;
    box-shadow:0 15px 35px rgba(0,0,0,.25);
    animation:fadeIn .6s ease;
}

@keyframes fadeIn{
from{
opacity:0;
transform:translateY(30px);
}
to{
opacity:1;
transform:translateY(0);
}
}
.logo{
    text-align:center;
    font-size:32px;
    font-weight:bold;
    color:#007bff;
}

.title{
    text-align:center;
    color:#666;
    margin-top:5px;
    margin-bottom:25px;
}

label{
    display:block;
    margin-top:15px;
    font-weight:bold;
}

select,
input{
width:100%;
height:48px;
border:1px solid #dcdcdc;
border-radius:10px;
padding:12px;
margin-top:6px;
font-size:15px;
outline:none;
transition:.3s;
}

select:focus,
input:focus{
border-color:#0d6efd;
box-shadow:0 0 10px rgba(13,110,253,.25);
}

button{
width:100%;
height:50px;
margin-top:25px;
border:none;
border-radius:10px;
background:linear-gradient(90deg,#0d6efd,#00b4ff);
color:white;
font-size:18px;
font-weight:bold;
cursor:pointer;
transition:.3s;
}

button:hover{
transform:translateY(-2px);
box-shadow:0 10px 20px rgba(13,110,253,.35);
}

.extra{
    margin-top:20px;
    text-align:center;
}

.extra a{
    text-decoration:none;
    color:#007bff;
    font-weight:bold;
}

.extra p{
    margin-top:10px;
}
</style>

</head>

<body>
    

<div class="login-box">
    

<div class="logo">
    💼 HireTrack
</div>
<div class="title">Welcome Back</div>

<form action="login.jsp" method="post">

<label>Login As</label>

<select name="role" required>
    <option value="">-- Choose Role --</option>
    <option value="student">🎓 Student</option>
    <option value="company">🏢 Company</option>
</select>

<label>Email Address</label>

<input type="email"
name="email"
placeholder="Enter your email"
required>

<label>Password</label>

<input type="password"
name="password"
placeholder="Enter your password"
required>

<button type="submit">
Login
</button>

<div class="extra">

<a href="#">Forgot Password?</a>

<p>
Don't have an account?
<a href="register.jsp">Register</a>
</p>

</div>

</form>
<br>
<hr>
<br>
<center>

<a href="admin/adminlogin.jsp?role=admin"
class="btn"
style="
display:inline-block;
padding:12px 25px;
background:#212529;
color:white;
text-decoration:none;
border-radius:8px;
font-weight:bold;">
👨‍💼 Admin Login
</a>

</center>

</div>

</body>
</html>