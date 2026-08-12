<%@page import="java.sql.*"%>
<%@page import="MyPack.DBConnection"%>

<%
if(request.getMethod().equalsIgnoreCase("POST"))
{
    String companyEmail=(String)session.getAttribute("email");

    String jobTitle=request.getParameter("job_title");
    String jobType=request.getParameter("job_type");
    String salary=request.getParameter("salary");
    String location=request.getParameter("location");
    String skills=request.getParameter("skills");
    String description=request.getParameter("description");
    String lastDate=request.getParameter("last_date");

    Connection con=DBConnection.getConnection();

    PreparedStatement cp=con.prepareStatement("SELECT companyname FROM company WHERE email=?");
    cp.setString(1,companyEmail);

    ResultSet rs=cp.executeQuery();

    String companyName="";

    if(rs.next())
    {
        companyName=rs.getString("companyname");
    }

    PreparedStatement ps=con.prepareStatement(
    "INSERT INTO jobs(company_email,company_name,job_title,job_type,salary,location,skills,description,last_date) VALUES(?,?,?,?,?,?,?,?,?)");

    ps.setString(1,companyEmail);
    ps.setString(2,companyName);
    ps.setString(3,jobTitle);
    ps.setString(4,jobType);
    ps.setString(5,salary);
    ps.setString(6,location);
    ps.setString(7,skills);
    ps.setString(8,description);
    ps.setString(9,lastDate);

    int i=ps.executeUpdate();

    if(i>0)
    {
        out.println("<script>alert('Job Posted Successfully');location='managejobs.jsp';</script>");
    }

    con.close();
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Post Job</title>
<link href="../css/bootstrap.min.css" rel="stylesheet" type="text/css"/>
<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial, Helvetica, sans-serif;
}

body{
    background:linear-gradient(135deg,#4facfe,#00f2fe);
    display:flex;
    justify-content:center;
    align-items:center;
    min-height:100vh;
}

.container{
    width:450px;
    background:#fff;
    padding:30px;
    border-radius:15px;
    box-shadow:0 10px 30px rgba(0,0,0,0.3);
}

.container h2{
    text-align:center;
    color:#333;
    margin-bottom:20px;
}

label{
    display:block;
    margin-top:15px;
    margin-bottom:5px;
    font-weight:bold;
    color:#444;
}

input[type=text],
input[type=date],
select,
textarea{
    width:100%;
    padding:12px;
    border:1px solid #ccc;
    border-radius:8px;
    outline:none;
    font-size:15px;
    transition:.3s;
}

input:focus,
select:focus,
textarea:focus{
    border-color:#2196F3;
    box-shadow:0 0 8px rgba(33,150,243,.3);
}

textarea{
    height:120px;
    resize:none;
}

input[type=submit]{
    width:100%;
    margin-top:25px;
    padding:14px;
    border:none;
    border-radius:8px;
    background:#2196F3;
    color:white;
    font-size:18px;
    font-weight:bold;
    cursor:pointer;
    transition:.3s;
}

input[type=submit]:hover{
    background:#0b7dda;
    transform:scale(1.03);
}

</style>

</head>

<body>
<%@include file="sidebar.jsp"%>
<div class="content">
<div class="container">

<h2>Post New Job</h2>

<form action="postjob.jsp" method="post">

<label>Job Title</label>
<input type="text" name="job_title" required>

<label>Job Type</label>
<select name="job_type">
<option>Full Time</option>
<option>Part Time</option>
<option>Internship</option>
</select>

<label>Salary</label>
<input type="text" name="salary" required>

<label>Location</label>
<input type="text" name="location" required>

<label>Skills</label>
<input type="text" name="skills" required>

<label>Description</label>
<textarea name="description"></textarea>

<label>Last Date</label>
<input type="date" name="last_date" required>

<input type="submit" value="Post Job">

</form>

</div>
</div>
</body>
</html>