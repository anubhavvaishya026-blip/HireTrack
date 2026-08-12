<%@page import="java.sql.*"%>
<%@page import="MyPack.DBConnection"%>

<%
String companyEmail=(String)session.getAttribute("email");

if(companyEmail==null)
{
response.sendRedirect("../login.jsp");
return;
}

int id=Integer.parseInt(request.getParameter("id"));
String status=request.getParameter("status");

Connection con=DBConnection.getConnection();

PreparedStatement ps=con.prepareStatement(

"UPDATE applications SET status=? WHERE id=? AND company_email=?"

);

ps.setString(1,status);
ps.setInt(2,id);
ps.setString(3,companyEmail);

int i=ps.executeUpdate();

if(i>0)
{
%>

<script>

alert("Status Updated Successfully");

location="viewapplication.jsp";

</script>

<%
}
else
{
%>

<script>

alert("Update Failed");

location="viewapplication.jsp";

</script>

<%
}
%>