<%@page import="java.sql.*"%>
<%@page import="MyPack.DBConnection"%>

<%
String email=(String)session.getAttribute("email");

if(email==null)
{
response.sendRedirect("../login.jsp");
return;
}

int id=Integer.parseInt(request.getParameter("id"));

String skills=request.getParameter("skills");
String address=request.getParameter("address");
String cover=request.getParameter("cover_letter");

Connection con=DBConnection.getConnection();

PreparedStatement ps=con.prepareStatement(

"UPDATE applications SET skills=?,address=?,cover_letter=? WHERE id=? AND student_email=? AND status='Pending'"

);

ps.setString(1,skills);
ps.setString(2,address);
ps.setString(3,cover);
ps.setInt(4,id);
ps.setString(5,email);

int i=ps.executeUpdate();

if(i>0)
{
response.sendRedirect("viewapplication.jsp");
}
else
{
out.println("<script>");
out.println("alert('Only Pending Applications can be edited');");
out.println("location='viewapplication.jsp';");
out.println("</script>");
}
%>