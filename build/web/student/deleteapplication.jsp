<%@page import="java.sql.*"%>
<%@page import="MyPack.DBConnection"%>

<%
try
{
    String email = (String)session.getAttribute("email");

    if(email==null)
    {
        response.sendRedirect("../login.jsp");
        return;
    }

    String sid = request.getParameter("id");

    if(sid==null || sid.trim().equals(""))
    {
        out.println("Invalid Application ID");
        return;
    }

    int id = Integer.parseInt(sid);

    Connection con = DBConnection.getConnection();

    PreparedStatement ps = con.prepareStatement(
    "DELETE FROM applications WHERE id=? AND student_email=?");

    ps.setInt(1,id);
    ps.setString(2,email);

    int i = ps.executeUpdate();

    if(i>0)
    {
        response.sendRedirect("viewapplication.jsp");
    }
    else
    {
        out.println("Application not found or cannot be deleted.");
    }

    con.close();
}
catch(Exception e)
{
    out.println("<h3>Error : </h3>");
    out.println(e.getMessage());
}
%>