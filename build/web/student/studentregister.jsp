<%@ page import="java.sql.*" %>
<%@ page import="MyPack.DBConnection" %>

<%
if(request.getMethod().equalsIgnoreCase("POST"))
{
    String name=request.getParameter("name");
    String email=request.getParameter("email");
    String mobile=request.getParameter("mobile");
    String branch=request.getParameter("branch");
    String gender=request.getParameter("gender");
    String skills=request.getParameter("skills");
    String state=request.getParameter("state");
    String district=request.getParameter("district");
    String address=request.getParameter("address");
    String password=request.getParameter("password");
    String confirmPassword=request.getParameter("confirmPassword");

if(!password.equals(confirmPassword))
{
    out.println("<script>alert('Password and Confirm Password do not match');</script>");
    return;
}

    Connection con=DBConnection.getConnection();

    // <<< YAHAN SE TUMHARA NAYA CODE START HOGA >>>

    PreparedStatement check=con.prepareStatement("SELECT * FROM login WHERE email=?");
    check.setString(1,email);

    ResultSet rs=check.executeQuery();

    if(rs.next())
    {
        out.println("<script>alert('Email Already Registered');</script>");
    }
    else
    {
        PreparedStatement ps=con.prepareStatement("INSERT INTO student(name,email,mobile,branch,gender,skills,state,district,address,password) VALUES(?,?,?,?,?,?,?,?,?,?)");

        ps.setString(1,name);
        ps.setString(2,email);
        ps.setString(3,mobile);
        ps.setString(4,branch);
        ps.setString(5,gender);
        ps.setString(6,skills);
        ps.setString(7,state);
        ps.setString(8,district);
        ps.setString(9,address);
        ps.setString(10,password);

        int i=ps.executeUpdate();

        if(i>0)
        {
            PreparedStatement ps2=con.prepareStatement("INSERT INTO login(email,password,role) VALUES(?,?,?)");

            ps2.setString(1,email);
            ps2.setString(2,password);
            ps2.setString(3,"student");

            ps2.executeUpdate();

            response.sendRedirect("../login.jsp");
            return;
        }
    }

    con.close();
}
%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student Registration | HireTrack</title>
    <link href="../css/bootstrap.min.css" rel="stylesheet" type="text/css"/>
    <style>
        *{
            margin:0;
            padding:0;
            box-sizing:border-box;
            font-family:Arial,sans-serif;
        }

        body{
            background:#f4f7fc;
        }

        .container{
            width:450px;
            margin:40px auto;
            background:#fff;
            padding:30px;
            border-radius:10px;
            box-shadow:0 0 10px rgba(0,0,0,.2);
        }

        h2{
            text-align:center;
            color:#007bff;
            margin-bottom:20px;
        }

        label{
            font-weight:bold;
            display:block;
            margin-top:12px;
        }

        input,select,textarea{
            width:100%;
            padding:10px;
            margin-top:5px;
            border:1px solid #ccc;
            border-radius:5px;
        }

        textarea{
            resize:none;
            height:70px;
        }

        input[type=file]{
            border:none;
        }

        .btn{
            width:100%;
            padding:12px;
            background:#007bff;
            color:white;
            border:none;
            border-radius:5px;
            font-size:17px;
            margin-top:20px;
            cursor:pointer;
        }

        .btn:hover{
            background:#0056b3;
        }

        .login{
            text-align:center;
            margin-top:15px;
        }

        .login a{
            text-decoration:none;
            color:#007bff;
            font-weight:bold;
        }
    </style>

</head>

<body>

<div class="container">

<h2>Student Registration</h2>

<form action="studentregister.jsp" method="post">

<label>Full Name</label>
<input type="text" name="name" required>

<label>Email</label>
<input type="email" name="email" required>

<label>Mobile Number</label>
<input type="text" name="mobile" maxlength="10" required>

<label>Branch</label>
<input type="text" name="branch" placeholder="Cse , Electrical">

<label>Gender</label>
<select name="gender" required>
    <option value="">Select Gender</option>
    <option>Male</option>
    <option>Female</option>
    <option>Other</option>
</select>

<label>Skills</label>
<input type="text" name="skills" placeholder="Java, HTML, CSS">

<label>State</label>
<input type="text" name="state" placeholder="Enter your state">

<label>District</label>
<input type="text" name="district" placeholder="Enter your district"><!-- comment -->

<label>Address</label>
<textarea name="address"></textarea>


<label>Password</label>
<input type="password" name="password" required>

<label>Confirm Password</label>
<input type="password" name="confirmPassword" required>

<input type="submit" value="Register" class="btn">

</form>

<div class="login">
Already have an account?
<a href="../login.jsp">Login</a>
</div>

</div>

</body>
</html>