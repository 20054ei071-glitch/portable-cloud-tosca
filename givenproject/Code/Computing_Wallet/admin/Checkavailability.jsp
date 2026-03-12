
<jsp:directive.page import="java.sql.ResultSet"/>
<jsp:directive.page import="db.CloudDB"/><%
int i=0;

String empnam=request.getParameter("emp_nam");


System.out.println("Name is"+empnam);


CloudDB db=new CloudDB();

String sql_check="SELECT emp_logid FROM `emp_details` where emp_logid='"+empnam+"'";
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
	out.println("Requested Login ID is not  available");	
	//response.getWriter().write("Requested Display ID is not  available");
}
else
{
	System.out.println("Less than 0");
	out.println("Requested Login ID is available");
	//response.getWriter().write("Requested Display ID is available");
}

%>