<jsp:directive.page import="java.sql.ResultSet"/>
<%@page import="db.CloudDB"%>

<%
int i=0;

String mail_id=request.getParameter("mailid");


System.out.println("Name is"+mail_id);

CloudDB db=new CloudDB();

String sql_check="SELECT * FROM `org_details` where org_mail='"+mail_id+"'";
System.out.println("The Query is"+sql_check);
ResultSet rs_check=db.selectQuery(sql_check);

if(rs_check.next())
{
	i++;
	System.out.println("Sql Query is********************"+i);
}
if(i>0)
{
	System.out.println("greater than 0");
	out.println("Mail ID is not  available");	
	//response.getWriter().write("Requested Display ID is not  available");
}
else
{
	System.out.println("Less than 0");
	out.println("Mail ID is available");
	//response.getWriter().write("Requested Display ID is available");
}

%>