<%@page import="java.sql.*"%>
<%@page import="MyPack.DBConnection"%>

<%
if(request.getMethod().equalsIgnoreCase("POST"))
{
    String name=request.getParameter("name");
    String mobile=request.getParameter("mobile");
    String email=request.getParameter("email");
    String role=request.getParameter("role");
    String message=request.getParameter("message");

    Connection con=DBConnection.getConnection();

    PreparedStatement ps=con.prepareStatement(
    "insert into contact(name,mobile,email,role,message) values(?,?,?,?,?)");

    ps.setString(1,name);
    ps.setString(2,mobile);
    ps.setString(3,email);
    ps.setString(4,role);
    ps.setString(5,message);

    int i=ps.executeUpdate();

    if(i>0)
    {
%>

<script>
alert("Message Sent Successfully");
window.location="contact.jsp";
</script>

<%
    }
    else
    {
%>

<script>
alert("Message Not Sent");
</script>

<%
    }
}
%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

<title>Contact Us - HireTrack</title>
<link href="css/bootstrap.min.css" rel="stylesheet" type="text/css"/>
<script src="js/bootstrap.min.js" type="text/javascript"></script>
<!-- Bootstrap Already Linked -->

</head>

<body style="background:#f8f9fa;">


<%@include file="header.jsp"%>


<!-- Contact Section -->


<div class="container my-5">


<div class="text-center mb-5">

<h1 style="font-size:40px;font-weight:bold;color:#212529;">
Contact Us
</h1>


<p style="color:#6c757d;font-size:18px;">
We are here to help you. Contact us anytime.
</p>


</div>





<div class="row g-4">



<!-- Contact Details -->


<div class="col-md-5">


<div class="card shadow p-4"
style="border-radius:15px;border:none;">


<h3 style="color:#0d6efd;">
Get In Touch
</h3>


<p style="margin-top:20px;font-size:17px;">
📍 <b>Address:</b> Lucknow, Uttar Pradesh
</p>


<p style="font-size:17px;">
✉ <b>Email:</b> support@hiretrack.com
</p>


<p style="font-size:17px;">
⏰ <b>Timing:</b> Mon - Sat (9 AM - 6 PM)
</p>


</div>


</div>






<!-- Contact Form -->


<div class="col-md-7">


<div class="card shadow p-4"
style="border-radius:15px;border:none;">


<h3 style="color:#0d6efd;">
Send Message
</h3>


<form action="contact.jsp" method="post">


<div class="mb-3">

<label class="form-label">
Name
</label>

<input type="text"
name="name"
class="form-control"
placeholder="Enter your name"
style="border-radius:10px;"
required>

</div>
    <label class="form-label">
Mobile Number
</label>
<input type="text"
name="mobile"
class="form-control"
placeholder="Enter your mobile number"
style="border-radius:10px;"
required>



<div class="mb-3">

<label class="form-label">
Email
</label>
    
<input type="email"
name="email"
class="form-control"
placeholder="Enter your email"
style="border-radius:10px;"
required>

</div>


<label>Who are you ?</label>

<select name="role" required class="form-control" style="border-radius:10px;">
    <option value="">-- Choose Role --</option>
    <option value="student">🎓 Student</option>
    <option value="company">🏢 Company</option>
</select>





<div class="mb-3">

<label class="form-label">
Message
</label>


<textarea class="form-control" name="message"
rows="5"
placeholder="Write your message"
style="border-radius:10px;"></textarea>


</div>





<button type="submit"
class="btn btn-primary"
style="padding:10px 30px;border-radius:25px;">

Send Message

</button>



</form>


</div>


</div>



</div>


</div>






<!-- Footer -->


<footer class="bg-dark text-white text-center p-3">

<p style="margin:0;">
©️ 2026 HireTrack | All Rights Reserved
</p>


</footer>



</body>
</html>