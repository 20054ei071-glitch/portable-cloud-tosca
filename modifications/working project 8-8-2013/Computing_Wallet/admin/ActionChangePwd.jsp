<jsp:directive.page import="java.sql.ResultSet"/>
<jsp:directive.page import="db.CloudDB"/><%
String admin_id=(String)session.getAttribute("Admin_id");
String admin_name=(String)session.getAttribute("AdminName");
String old_pwd=request.getParameter("oldpwd");
String new_pwd=request.getParameter("newpwd");

String get_pwd="";
String sql_slt="SELECT * FROM `login_details` where login_id='"+admin_id+"'";
CloudDB db=new CloudDB();
ResultSet rs_slt=db.selectQuery(sql_slt);

if(rs_slt.next())
{
	get_pwd=rs_slt.getString(4);
}

System.out.println("The Old Pwd is"+old_pwd);
System.out.println("The Database Pwd is"+get_pwd);

if(get_pwd.equals(old_pwd))
{
	String sql_up="UPDATE login_details l SET password='"+new_pwd+"' where login_id='"+admin_id+"' and username='"+admin_name+"'";
	db.updateQuery(sql_up);
	System.out.println("Updated Successfully");
%>
<jsp:forward page="OrgAdminHandler.jsp">
<jsp:param name="" value=""/>
</jsp:forward>	
<%
}
else
{
%>	
<jsp:forward page="OrgChangePassword.jsp">
<jsp:param name="Err" value="InValid Old Password"/>
</jsp:forward>	
<%
}
%>
