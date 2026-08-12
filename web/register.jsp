<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Register - HireTrack</title>
    <link href="css/bootstrap.min.css" rel="stylesheet" type="text/css"/>
    <style>
        body{
            font-family: Arial, sans-serif;
            background:#f2f2f2;
            display:flex;
            justify-content:center;
            align-items:center;
            height:100vh;
        }

        .box{
            width:350px;
            background:#fff;
            padding:30px;
            border-radius:10px;
            box-shadow:0 0 10px rgba(0,0,0,.2);
        }

        h2{
            text-align:center;
            color:#007bff;
        }

        .role{
            margin:20px 0;
        }

        .role label{
            display:block;
            margin:15px 0;
            font-size:18px;
            cursor:pointer;
        }

        button{
            width:100%;
            padding:12px;
            background:#007bff;
            color:white;
            border:none;
            border-radius:5px;
            font-size:18px;
            cursor:pointer;
        }

        button:hover{
            background:#0056b3;
        }
    </style>

</head>

<body>

<div class="box">

    <h2>Select Register Type</h2>

    <form>

        <div class="role">

            <label>
                <input type="radio" name="role" value="student">
                Student
            </label>

            <label>
                <input type="radio" name="role" value="company">
                Company
            </label>

        </div>

        <button type="button" onclick="goRegister()">
            Register
        </button>

    </form>

</div>

<script>

function goRegister(){

    var role=document.querySelector('input[name="role"]:checked');

    if(role==null){
        alert("Please select Student or Company");
        return;
    }

    if(role.value=="student"){
        window.location="../HireTrack/student/studentregister.jsp";
    }
    else{
        window.location="../HireTrack/company/companyregister.jsp";
    }

}

</script>

</body>
</html>