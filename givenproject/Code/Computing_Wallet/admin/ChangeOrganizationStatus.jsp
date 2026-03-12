<%@page import="db.CloudDB"%>
<%@page import="java.sql.ResultSet"%>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1" />
	<script type="text/JavaScript" src="script/script.js"></script>	
	<link rel="stylesheet" href="CSS/style.css" type="text/css" />

<script language="javascript">
    function validate()
	  {
	      if(document.BlockForm.blockstatus.value=="select")
	      {     
                alert("Select Either Block or Active");
			    return false;
	      }

	      return true;  	
	  }
</script>
</head>
<%

String organ_name="";
String admin_status="";


if(session.getAttribute("login_id")==null ||session.getAttribute("login_id")=="" )
{
   response.sendRedirect("index.jsp");
  }
  
String emp_id=request.getParameter("emp"); 

System.out.println("The Emp_id is"+emp_id);

CloudDB db=new CloudDB();

String sql_slt="SELECT `cloudcomputing`.`login_details`.`emp_id`, `cloudcomputing`.`org_details`.`org_name`,  `cloudcomputing`.`emp_details`.`org_id`, `cloudcomputing`.`emp_details`.`emp_id`,  `cloudcomputing`.`login_details`.`status`  FROM        `cloudcomputing`.`login_details` JOIN `cloudcomputing`.`emp_details` ON `cloudcomputing`.`login_details`.`emp_id` = `cloudcomputing`.`emp_details`.`emp_id` JOIN `cloudcomputing`.`org_details` ON `cloudcomputing`.`emp_details`.`org_id` = `cloudcomputing`.`org_details`.`org_id`    WHERE `cloudcomputing`.`login_details`.`emp_id` ='"+emp_id+"'";


ResultSet rs_slt=db.selectQuery(sql_slt);
  
while(rs_slt.next())
{
	organ_name=rs_slt.getString(2);
	admin_status=rs_slt.getString(5);
}
System.out.println("The organ Name"+organ_name);  
%>
<body  onload="MM_preloadImages('image/menus.gif','image/menusf.gif','image/freea.gif','image/aboutb.gif')">
<div id="fullpage">
       <div id="header"><jsp:include page="header.jsp" /></div>
     
                               <div id="midtop">
									 <div id="midtopee">
									     <div id="blink">
										    <a href="AdminHandler.jsp" class="current">Home</a>
																				     </div>
								     </div>
							   </div>
													      
  <div id="midcontbody">
  <table>
					  <tr>
					    <td>&nbsp;</td>
					    <td align="right">&nbsp;</td>
      </tr>
	  <tr><td colspan="2">&nbsp;</td></tr>
					  <tr>
					    <td>
						<table width="232" align="center">
						   <tr bgcolor="#FFFFFF">
						     <td align="center">Admin Process </td>
					      </tr>
						  <tr><td>&nbsp;</td></tr>
						   <tr align="center">
						     <td><a href="AddNewOrganization.jsp">Add New Organization </a></td>
   					      </tr>
						     <tr><td colspan="3">&nbsp;</td></tr>  					      
						     					   <tr align="center">
						     <td><a href="ViewOrganization.jsp">View Organization</a></td>
   					      </tr>   
						    <tr><td colspan="3">&nbsp;</td></tr>
						   <tr>
						      <td align="center"><a href="BlockAccountDetails.jsp">Block The Account </a></td>
						   </tr>
						     <tr><td colspan="3">&nbsp;</td></tr>
						</table>
						</td>
					    <td valign="top">
					      <form name="BlockForm" method="post" action="ActionBlockForm.jsp" onsubmit="return validate();">
					      <table>
					      <tr bgcolor="#FFFFFF" class="topcon">
					        <td colspan="3" align="center">Block The Organization Login Status </td>
				          </tr>
						  <tr><td colspan="3">&nbsp;</td></tr>
					      <tr>
					        <td align="right">Name Of the Organization </td>
					        <td align="center"><strong>:</strong></td>
					        <td><%=organ_name%></td>
				          </tr>
					      <tr>
					        <td align="right">Current Status </td>
					        <td align="center"><strong>:</strong></td>
					        <td><label>
					          <select name="blockstatus" id="blockstatus">
							    <option value="<%=admin_status%>"><%=admin_status%></option>
							    <option value="select">--Select--</option>
								<option value="Blocked">Block</option>
								<option vlaue="Access">Active</option>
				            </select>
					        </label></td>
				          </tr>
					      <tr>
					        <td>&nbsp;</td>
					        <td>&nbsp;</td>
					        <td>&nbsp;</td>
				          </tr>
					      <tr>
					        <td width="169">&nbsp;</td>
				            <td width="13">&nbsp;</td>
				            <td width="325"><label>
				              <input type="submit" name="Submit" value="Update" />
				            <input type="hidden" name="Id" value="<%=emp_id%>" /></label> </td>
					      </tr>
					      <tr>
					        <td colspan="3">&nbsp;</td>
				          </tr>
					      <tr>
					      <td colspan="3">&nbsp;</td>
					     
					    </tr></table></form></td>
      </tr>
					  <tr>
					    <td>&nbsp;</td>
					    <td>&nbsp;</td>
      </tr>
					  <tr>
					     <td width="237">&nbsp;</td>
					     <td width="531">&nbsp;</td>
					  </tr>
					</table>
  </div>
					
		<div id="footer"> <jsp:include page="footer.jsp" /> </div>
				
</div>
</body>
</html>