<%@page import="java.sql.*"%>
<%@page import="MyPack.DBConnection"%>

<%
String email=(String)session.getAttribute("email");

if(email==null)
{
    response.sendRedirect("../login.jsp");
    return;
}

String name=request.getParameter("name");
String mobile=request.getParameter("mobile");
String branch=request.getParameter("branch");
String skills=request.getParameter("skills");
String address=request.getParameter("address");

Connection con=DBConnection.getConnection();

PreparedStatement ps=con.prepareStatement(
"UPDATE student SET name=?,mobile=?,branch=?,skills=?,address=? WHERE email=?");

ps.setString(1,name);
ps.setString(2,mobile);
ps.setString(3,branch);
ps.setString(4,skills);
ps.setString(5,address);
ps.setString(6,email);

int i=ps.executeUpdate();

if(i>0)
{
    response.sendRedirect("myprofile.jsp");
}
else
{
    out.println("Profile Update Failed");
}
%>