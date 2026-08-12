<%@page import="java.sql.*"%>
<%@page import="MyPack.DBConnection"%>

<%
String role=(String)session.getAttribute("role");

if(role==null || !role.equals("admin"))
{
    response.sendRedirect("../login.jsp");
    return;
}

try
{
    int id=Integer.parseInt(request.getParameter("id"));

    Connection con=DBConnection.getConnection();

    // Delete all applications of this job

    PreparedStatement ps1=con.prepareStatement(
    "DELETE FROM applications WHERE job_id=?");

    ps1.setInt(1,id);

    ps1.executeUpdate();

    // Delete Job

    PreparedStatement ps2=con.prepareStatement(
    "DELETE FROM jobs WHERE id=?");

    ps2.setInt(1,id);

    ps2.executeUpdate();

    con.close();

    response.sendRedirect("manageJobs.jsp");
}
catch(Exception e)
{
    out.println("<h3 style='color:red;'>"+e.getMessage()+"</h3>");
}
%>