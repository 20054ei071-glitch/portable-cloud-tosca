<%@page import="db.CloudDB"%>
<%@page import="java.sql.ResultSet"%>
<%
  CloudDB db=new CloudDB();
  String f_id=request.getParameter("fid");
  String empid="";
  int pid=0;
  String sql_slt="SELECT * FROM `file_details` where f_id='"+f_id+"'";
  ResultSet rs=db.selectQuery(sql_slt);
  
  if(rs.next())
  {
	  empid=rs.getString(3);
  }
		  
 String sql="SELECT `cloudcomputing`.`emp_details`.`p_id` FROM `cloudcomputing`.`file_details` JOIN `cloudcomputing`.`emp_details` ON `cloudcomputing`.`file_details`.`emp_id` = `cloudcomputing`.`emp_details`.`emp_id`  AND `cloudcomputing`.`file_details`.`emp_id` = `cloudcomputing`.`emp_details`.`emp_id` WHERE `cloudcomputing`.`file_details`.`f_id` ='"+empid+"'";
 
 ResultSet rs_id=db.selectQuery(sql);

 if(rs_id.next())
 {
	 pid=rs_id.getInt(1);
 }
if((pid>=4) || (pid>=5))
{
	
	
	String sql_up="UPDATE file_details f SET fileview='Deleted' where f_id='"+f_id+"'";
	db.updateQuery(sql_up);
	response.sendRedirect("FileDeletedSuccess.jsp");
	
}
else
{
	response.sendRedirect("PermissionDenied.jsp");
}
%>