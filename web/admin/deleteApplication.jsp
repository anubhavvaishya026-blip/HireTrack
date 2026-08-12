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

    PreparedStatement ps=con.prepareStatement(
    "DELETE FROM applications WHERE id=?");

    ps.setInt(1,id);

    ps.executeUpdate();

    con.close();

    response.sendRedirect("manageApplications.jsp");
}
catch(Exception e)
{
    out.println("<h3 style='color:red;'>"+e.getMessage()+"</h3>");
}
%>