<%@page import="java.sql.*"%>
<%@page import="MyPack.DBConnection"%>

<%
String id=request.getParameter("id");

Connection con=DBConnection.getConnection();

PreparedStatement ps=con.prepareStatement(
"DELETE FROM jobs WHERE id=?");

ps.setString(1,id);

ps.executeUpdate();

response.sendRedirect("managejobs.jsp");
%>