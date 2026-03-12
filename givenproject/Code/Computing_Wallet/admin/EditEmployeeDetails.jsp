
<%@page import="db.CloudDB"%>
<%@page import="java.sql.ResultSet"%><jsp:useBean id="mybean" class="Common.GetData"></jsp:useBean>
<%
 mybean.doPost(request,response);

%>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1" />
	<script type="text/JavaScript" src="script/script.js"></script>	
	<script language="javascript" src="script/trim.js"></script>
	<link rel="stylesheet" href="CSS/style.css" type="text/css" />
<script language="javascript">
   function validate()
     {
	    if(document.EditNewEmp.empname.value=="")
		{
       	   alert("Enter The Employee Name");
		   document.EditNewEmp.empname.focus();
		   return false;
		}
		if(document.EditNewEmp.empdesgn.value=="")
		{
       	   alert("Enter The Employee Designation");
		   document.EditNewEmp.empdesgn.focus();
		   return false;
		}
		if(document.EditNewEmp.team.value=="0")
		{
       	   alert("Select The Team For employee");
		   document.EditNewEmp.team.focus();
		   return false;
		}
		if(document.EditNewEmp.permission.value=="0")
		{
       	   alert("Select The Permission to employee");
		   document.EditNewEmp.permission.focus();
		   return false;
		}
		if(!isEmail(document.EditNewEmp.empmail.value))
		{
       	   alert("InValid Mai ID");
		   document.EditNewEmp.empmail.value="";
		   document.EditNewEmp.empmail.focus();
		   return false;
		}
		
		return true;
	 }
</script>
</head>
<%
if(session.getAttribute("login_id")==null ||session.getAttribute("login_id")=="" )
{
   response.sendRedirect("index.jsp");
  }
String empname="";
String empdesign="";
String empteam="";
String emprole="";
String empmail="";
String empid=request.getParameter("emp_id");
CloudDB db=new CloudDB();
String sql_slt="SELECT * FROM `emp_details` where emp_id='"+empid+"'";
ResultSet rs_slt=db.selectQuery(sql_slt);
if(rs_slt.next())
{
	empname=rs_slt.getString(4);
	empdesign=rs_slt.getString(5);
	emprole=rs_slt.getString(6);
	empmail=rs_slt.getString(8);
	
	
}
%>
<body  onload="MM_preloadImages('image/menus.gif','image/menusf.gif','image/freea.gif','image/aboutb.gif')">
<div id="fullpage">
       <div id="header"><jsp:include page="header.jsp" /></div> <div id="midtop">
									 <div id="midtopee">
									     <div id="blink">
										    <a href="OrgAdminHandler.jsp" class="current">Home</a>
											<a href="FeaturesCloudComputing.jsp">Features</a>
											<a href="SampleProcess.jsp">Sample Process&nbsp;</a>
									     </div>
								     </div>
							   </div>
													      
  <div id="midcont">
  <table>
					  <tr>
					    <td>&nbsp;</td>
					    <td align="right">&nbsp;&nbsp;</td>
      </tr>
	  <tr><td colspan="2">&nbsp;</td></tr>
					  <tr>
					    <td>
						<table width="238">
						   <tr bgcolor="#FFFFFF">
						     <td align="center">Organization Admin Process </td>
					       </tr>
						   <tr><td>&nbsp;</td></tr>
						   <tr align="center">
						     <td><a href="OrgAdminHandler.jsp">Home</a></td>
					      </tr>
						    <tr><td>&nbsp;</td></tr>
						   <tr align="center">
						     <td><a href="OrgChangePassword.jsp">Change Password </a></td>
					      </tr>
						    <tr><td>&nbsp;</td></tr>
						   <tr align="center">
						     <td><a href="CreateNewTeam.jsp">Create Team </a></td>
					      </tr>
						    <tr><td>&nbsp;</td></tr>
						   <tr align="center">
						     <td><a href="AddNewEmp.jsp">Add New Employees </a></td>
					      </tr>
						   <tr>
						     <td align="center"><a href="DeletedFilesView.jsp">Deleted Files Views </a></td>
					      </tr>
						   <tr>
						      <td width="202" align="center"><a href="ViewEmployees.jsp">View Employees </a></td>
						   </tr>
						</table>
						</td>
					    <td valign="top">
						<table>
						 
						<tr><td width="517" height="270" valign="top"><table><form name="EditNewEmp" action="ActionEditEmpdetails.jsp" method="post" onsubmit="return validate();">
						  <tr>
						    <td colspan="3" align="center"><strong>Edit Employee Information </strong></td>
					      </tr>
						  <tr>
						    <td>&nbsp;</td>
						    <td>&nbsp;</td>
						    <td>&nbsp;</td>
					      </tr>
						  <tr>
						    <td align="right"><span class="topcon">Edit Employee Name</span></td>
						    <td align="center"><strong>:</strong></td>
						    <td><label>
						      <input name="empname" type="text" id="empname" value="<%=empname%>"/>
						    </label></td>
					      </tr>
						  <tr>
						    <td align="right"><span class="topcon">Edit Employee Desgination</span></td>
						    <td align="center"><strong>:</strong></td>
						    <td><input name="empdesgn" type="text" id="empdesgn" value="<%=empdesign%>" /></td>
					      </tr>
						  <tr>
						    <td align="right"><span class="topcon">Edit The Team</span></td>
						    <td align="center"><strong>:</strong></td>
						    <td><select name="team" id="team">
                              <%=mybean.getMstTeam()%>
                            </select></td>
					      </tr>
						  <tr>
						    <td align="right"><span class="topcon">Edit Rights Level</span></td>
						    <td align="center"><strong>:</strong></td>
						    <td><select name="permission">
							          
							  			  <%=mybean.getMstPermission()%>
							</select></td>
					      </tr>
						  <tr>
						    <td align="right"><span class="topcon">Edit Mail ID</span></td>
						    <td align="center"><strong>:</strong></td>
						    <td><input name="empmail" type="text" id="empmail" value="<%=empmail%>"/></td>
					      </tr>
						  <tr>
						    <td>&nbsp;</td>
						    <td>&nbsp;</td>
						    <td>&nbsp;</td>
					      </tr>
						  <tr>
						    <td>&nbsp;</td>
						    <td>&nbsp;</td>
						    <td>&nbsp;</td>
					      </tr>
						  <tr>
						    <td width="189">&nbsp;</td>
					        <td width="16">&nbsp;</td>
					        <td width="296">
					          <input type="submit" name="Submit" value="Edit Info" />
							  <input type="hidden" name="EmpID" value="<%=empid%>" />
					       </td>
						  </tr>
						  <tr><td colspan="3">&nbsp;</td>
						</tr></form></table></td>
						</tr>
						</table>
						</td>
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