<%@page import="java.sql.*"%>
<%@page import="MyPack.DBConnection"%>

<%
String role=(String)session.getAttribute("role");

if(role==null || !role.equals("admin"))
{
    response.sendRedirect("../login.jsp");
    return;
}

String id=request.getParameter("id");

try
{
    Connection con=DBConnection.getConnection();

    /* Company Email */

    PreparedStatement ps=con.prepareStatement(
    "SELECT email FROM company WHERE id=?");

    ps.setInt(1,Integer.parseInt(id));

    ResultSet rs=ps.executeQuery();

    String email="";

    if(rs.next())
    {
        email=rs.getString("email");
    }

    /* Delete Company */

    PreparedStatement ps1=con.prepareStatement(
    "DELETE FROM company WHERE id=?");

    ps1.setInt(1,Integer.parseInt(id));

    ps1.executeUpdate();

    /* Delete Login */

    PreparedStatement ps2=con.prepareStatement(
    "DELETE FROM login WHERE email=?");

    ps2.setString(1,email);

    ps2.executeUpdate();

    /* Delete Company Jobs */

    PreparedStatement ps3=con.prepareStatement(
    "DELETE FROM jobs WHERE company_email=?");

    ps3.setString(1,email);

    ps3.executeUpdate();

    /* Delete Company Applications */

    PreparedStatement ps4=con.prepareStatement(
    "DELETE FROM applications WHERE company_email=?");

    ps4.setString(1,email);

    ps4.executeUpdate();

    con.close();

    response.sendRedirect("manageCompanies.jsp");
}
catch(Exception e)
{
    out.println(e);
}
%>