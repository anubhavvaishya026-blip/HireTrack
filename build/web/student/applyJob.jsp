<%@page import="java.sql.*"%>
<%@page import="MyPack.DBConnection"%>

<%
String studentEmail=(String)session.getAttribute("email");

if(studentEmail==null)
{
    response.sendRedirect("../login.jsp");
    return;
}

int jobId=Integer.parseInt(request.getParameter("job_id"));
String coverLetter=request.getParameter("cover_letter");

Connection con=DBConnection.getConnection();

/* Duplicate Apply Check */

PreparedStatement check=con.prepareStatement(
"SELECT * FROM applications WHERE job_id=? AND student_email=?");

check.setInt(1,jobId);
check.setString(2,studentEmail);

ResultSet rsCheck=check.executeQuery();

if(rsCheck.next())
{
%>

<script>
alert("You have already applied for this job.");
location="jobs.jsp";
</script>

<%
return;
}

/* Student Details */

PreparedStatement psStudent=con.prepareStatement(
"SELECT * FROM student WHERE email=?");

psStudent.setString(1,studentEmail);

ResultSet rsStudent=psStudent.executeQuery();

String studentName="";
String branch="";
String skills="";
String address="";

if(rsStudent.next())
{
studentName=rsStudent.getString("name");
branch=rsStudent.getString("branch");
skills=rsStudent.getString("skills");
address=rsStudent.getString("address");
}

/* Company Email */

PreparedStatement psJob=con.prepareStatement(
"SELECT company_email FROM jobs WHERE id=?");

psJob.setInt(1,jobId);

ResultSet rsJob=psJob.executeQuery();

String companyEmail="";

if(rsJob.next())
{
companyEmail=rsJob.getString("company_email");
}

/* Insert Application */

PreparedStatement ps=con.prepareStatement(

"INSERT INTO applications(job_id,student_email,student_name,skills,branch,address,company_email,apply_date,status,cover_letter) VALUES(?,?,?,?,?,?,?,NOW(),'Pending',?)"

);

ps.setInt(1,jobId);
ps.setString(2,studentEmail);
ps.setString(3,studentName);
ps.setString(4,skills);
ps.setString(5,branch);
ps.setString(6,address);
ps.setString(7,companyEmail);
ps.setString(8,coverLetter);

int i=ps.executeUpdate();

if(i>0)
{
%>

<script>
alert("Application Submitted Successfully.");
location="viewapplication.jsp";
</script>

<%
}
else
{
%>

<script>
alert("Application Failed.");
history.back();
</script>

<%
}
%>