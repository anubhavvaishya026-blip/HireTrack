<%@ page import="java.sql.*" %>
<%@ page import="MyPack.DBConnection" %>

<%
if(request.getMethod().equalsIgnoreCase("POST"))
{
    String companyname=request.getParameter("companyname");
    String email=request.getParameter("email");
    String mobile=request.getParameter("mobile");
    String website=request.getParameter("website");
    String industry = request.getParameter("industry");
    String description = request.getParameter("description");
    String address=request.getParameter("address");
    String password=request.getParameter("password");
    String confirmPassword=request.getParameter("confirmPassword");

if(!password.equals(confirmPassword))
{
    out.println("<script>alert('Password and Confirm Password do not match');</script>");
    return;
}

    Connection con=DBConnection.getConnection();

    // ===== YAHAN YE CODE PASTE KARNA HAI =====

    PreparedStatement check=con.prepareStatement("SELECT * FROM login WHERE email=?");
    check.setString(1,email);

    ResultSet rs=check.executeQuery();

    if(rs.next())
    {
        out.println("<script>alert('Email Already Registered');</script>");
    }
    else
    {
        PreparedStatement ps=con.prepareStatement("INSERT INTO company(companyname,email,mobile,website,industry,description,address,password) VALUES(?,?,?,?,?,?,?,?)");

        ps.setString(1,companyname);
        ps.setString(2,email);
        ps.setString(3,mobile);
        ps.setString(4,website);
        ps.setString(5,industry);
        ps.setString(6,description);
        ps.setString(7,address);
        ps.setString(8,password);

        int i=ps.executeUpdate();

        if(i>0)
        {
            PreparedStatement ps2=con.prepareStatement("INSERT INTO login(email,password,role) VALUES(?,?,?)");

            ps2.setString(1,email);
            ps2.setString(2,password);
            ps2.setString(3,"company");

            ps2.executeUpdate();

            response.sendRedirect(request.getContextPath()+"/login.jsp");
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
    <title>Company Registration | HireTrack</title>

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
            width:500px;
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
            display:block;
            margin-top:12px;
            font-weight:bold;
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
            height:80px;
        }

        input[type=file]{
            border:none;
        }

        .btn{
            width:100%;
            padding:12px;
            margin-top:20px;
            background:#007bff;
            color:white;
            border:none;
            border-radius:5px;
            font-size:17px;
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

<h2>Company Registration</h2>

<form action="companyregister.jsp" method="post" >

<label>Company Name</label>
<input type="text" name="companyname" required>

<label>Email</label>
<input type="email" name="email" required>

<label>Phone Number</label>
<input type="text" name="mobile" maxlength="10" required>

<label>Website</label>
<input type="url" name="website" placeholder="https://example.com">

<label>Industry Type</label>
<select name="industry" required>
    <option value="">Select Industry</option>
    <option>Software</option>
    <option>IT Services</option>
    <option>Finance</option>
    <option>Healthcare</option>
    <option>Education</option>
    <option>Manufacturing</option>
    <option>Other</option>
</select>



<label>Company Description</label>
<textarea name="description" placeholder="About your company"></textarea>

<label>Company Address</label>
<textarea name="address" required></textarea>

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