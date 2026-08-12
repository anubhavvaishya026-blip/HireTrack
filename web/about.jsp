<%-- 
    Document   : companies
    Created on : 16 Jul 2026, 11:51:16 pm
    Author     : vishalyadav
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
        <script src="js/bootstrap.min.js" type="text/javascript"></script>
        <link href="css/bootstrap.min.css" rel="stylesheet" type="text/css"/>
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    </head>
    <body>
        <%@include file="header.jsp"%>
        <!-- About Hero Section -->

<section style="
height:500px;
background:linear-gradient(rgba(0,0,0,0.6),rgba(0,0,0,0.6)),url('images/about-bg.jpg');
background-size:cover;
background-position:center;
display:flex;
align-items:center;
justify-content:center;
text-align:center;
color:white;
">

    <div style="width:70%;">

        <h1 style="
        font-size:45px;
        font-weight:bold;
        margin-bottom:20px;
        ">
            Connecting Talent With Opportunities
        </h1>


        <p style="
        font-size:20px;
        line-height:1.6;
        ">
            HireTrack is a smart hiring platform that connects 
            students, freshers and companies for better career opportunities.
        </p>


        <a href="login.jsp" 
        style="
        display:inline-block;
        margin-top:20px;
        background:#ff7a00;
        color:white;
        padding:12px 30px;
        border-radius:30px;
        text-decoration:none;
        font-weight:bold;
        ">
            Explore Jobs
        </a>

    </div>

</section>
        <!-- Who We Are Section -->

<section style="
padding:70px 10%;
background:#f8f9fa;
">

<div style="
display:flex;
align-items:center;
justify-content:space-between;
gap:40px;
flex-wrap:wrap;
">


<!-- Left Content -->

<div style="
flex:1;
min-width:300px;
">

<h2 style="
font-size:36px;
color:#222;
margin-bottom:20px;
">
Who We Are?
</h2>


<p style="
font-size:18px;
line-height:1.8;
color:#555;
">

HireTrack is a modern recruitment platform designed to connect 
students, fresh graduates and companies on a single platform.

We help students discover job opportunities, apply for suitable 
positions and build their careers.

For companies, HireTrack provides an easy way to find talented 
and skilled candidates.

</p>


<a href="contact.jsp"
style="
display:inline-block;
margin-top:20px;
padding:12px 28px;
background:#ff7a00;
color:white;
border-radius:25px;
text-decoration:none;
">
Contact Us
</a>


</div>


<!-- Right Image -->

<div style="
flex:1;
min-width:300px;
text-align:center;
">

<img src="image/about.jpeg"
style="
width:100%;
max-width:450px;
border-radius:15px;
box-shadow:0px 5px 20px rgba(0,0,0,0.2);
">

</div>


</div>

</section>
         <!-- Services Section -->

<section style="
padding:70px 10%;
background:#f8f9fa;
text-align:center;
">


<h2 style="
font-size:36px;
color:#222;
margin-bottom:15px;
">
Our Services
</h2>


<p style="
font-size:18px;
color:#555;
max-width:800px;
margin:auto;
">
HireTrack provides complete career and hiring solutions for
students and companies.
</p>



<div style="
display:flex;
justify-content:center;
gap:30px;
flex-wrap:wrap;
margin-top:45px;
">


<!-- Service 1 -->

<div style="
width:270px;
padding:30px;
background:white;
border-radius:15px;
box-shadow:0 5px 15px rgba(0,0,0,0.1);
">


<h3 style="
color:#ff7a00;
font-size:24px;
">
🔍 Job Search
</h3>


<p style="
color:#555;
line-height:1.6;
">
Find suitable jobs according to your skills, education and
career goals.
</p>


</div>



<!-- Service 2 -->

<div style="
width:270px;
padding:30px;
background:white;
border-radius:15px;
box-shadow:0 5px 15px rgba(0,0,0,0.1);
">


<h3 style="
color:#ff7a00;
font-size:24px;
">
🏢 Recruitment
</h3>


<p style="
color:#555;
line-height:1.6;
">
Helping companies hire talented and qualified candidates easily.
</p>


</div>



<!-- Service 3 -->

<div style="
width:270px;
padding:30px;
background:white;
border-radius:15px;
box-shadow:0 5px 15px rgba(0,0,0,0.1);
">


<h3 style="
color:#ff7a00;
font-size:24px;
">
🎓 Internship
</h3>


<p style="
color:#555;
line-height:1.6;
">
Connect students with internship opportunities to gain experience.
</p>


</div>



<!-- Service 4 -->

<div style="
width:270px;
padding:30px;
background:white;
border-radius:15px;
box-shadow:0 5px 15px rgba(0,0,0,0.1);
">


<h3 style="
color:#ff7a00;
font-size:24px;
">
💼 Career Support
</h3>


<p style="
color:#555;
line-height:1.6;
">
Get guidance for resume, skills improvement and career growth.
</p>


</div>


</div>


</section>
        <!-- Footer Section -->

<footer style="background:#0d1b2a;color:white;padding:60px 0 20px;">

<div class="container">

<div class="row">

<div class="col-md-4">

<h3 class="fw-bold"style="color: orange;">HireTrack</h3>

<p>
Connecting talented students with top companies across India.
</p>

</div>

<div class="col-md-2">

<h5>Quick Links</h5>

<ul class="list-unstyled">

<li><a href="index.jsp" class="text-white text-decoration-none">Home</a></li>

<li><a href="jobs.jsp" class="text-white text-decoration-none">Jobs</a></li>

<li><a href="companies.jsp" class="text-white text-decoration-none">Companies</a></li>

<li><a href="about.jsp" class="text-white text-decoration-none">About</a></li>

</ul>

</div>

<div class="col-md-3">

<h5>Contact</h5>

<p>Email: support@hiretrack.com</p>

<p>Phone: +91 9876543210</p>

<p>Lucknow, Uttar Pradesh</p>

</div>

<div class="col-md-3">

<h5>Follow Us</h5>

<a href="https://www.facebook.com"><i class="bi bi-facebook fs-3 me-3"></i></a>

<a href="https://www.instagram.com"><i class="bi bi-instagram fs-3 me-3"></i></a>

<a href="https://www.linkedin.com"><i class="bi bi-linkedin fs-3 me-3"></i></a>

<a href="https://www.twitter.com"><i class="bi bi-twitter-x fs-3"></i></a>

</div>

</div>

<hr style="background:white;">

<div class="text-center">

©️ 2026 HireTrack | All Rights Reserved.

</div>

</div>

</footer>

    </body>
</html>
