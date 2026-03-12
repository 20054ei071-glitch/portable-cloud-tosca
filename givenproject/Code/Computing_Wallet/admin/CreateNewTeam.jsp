
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1" />
	<script type="text/JavaScript" src="script/script.js"></script>	
	<link rel="stylesheet" href="CSS/style.css" type="text/css" />
		<SCRIPT type="text/javascript">
    window.history.forward();
    function noBack() { window.history.forward(); }
</SCRIPT>
	
<script language="javascript">
   function validate()
     {
	    if(document.AddNewTeam.teamname.value=="")
		{
       	   alert("Enter The Team  Name");
		   document.AddNewTeam.teamname.focus();
		   return false;
		}
		if(document.AddNewTeam.teamdes.value=="")
		{
       	   alert("Enter The Team Description" );
		   document.AddNewTeam.teamdes.focus();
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
%>
<body  onload="MM_preloadImages('image/menus.gif','image/menusf.gif','image/freea.gif','image/aboutb.gif')" 
onload="noBack();"
    onpageshow="if (event.persisted) noBack();" onunload="">
<div id="fullpage">
       <div id="header"><jsp:include page="header.jsp" /></div>
     
                               <div id="midtop">
									 <div id="midtopee">
									     <div id="blink">
										    <a href="OrgAdminHandler.jsp" class="current">Home</a>
																		     </div>
								     </div>
							   </div>
													      
  <div id="midcontbody">
  <table>
					  <tr>
					    <td>&nbsp;</td>
					    <td align="right">&nbsp;&nbsp;</td>
      </tr>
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
						     <td>&nbsp;</td>
					      </tr>
						   <tr>
						      <td width="202" align="center"><a href="ViewEmployees.jsp">View Employees </a></td>
						   </tr>
						</table>
						</td>
					    <td valign="top">
					     <form name="AddNewTeam" action="ActionAddNewTeam.jsp" method="post" onsubmit="return validate();">
					     <table width="524" style="width: 524px;">
						  <tr>
					        <td colspan="2" align="center" class="topcon">Welcome To Create New Team </td>
				          </tr>
						  <tr><td colspan="2">&nbsp;</td></tr>
					      <tr>
					        <td align="right">Team Name </td>
					        <td><label>
					          <input name="teamname" type="text" id="teamname" />
					        </label></td>
					        </tr>
					      <tr>
					        <td align="right">Team Description </td>
					        <td><label>
					          <textarea name="teamdes" id="teamdes"></textarea>
					        </label></td>
					        </tr>
					      <tr>
					        <td width="155">&nbsp;</td>
				            <td width="357"><label>
				              <input type="submit" name="Submit" value="Add" />
				            </label></td>
					      </tr></table></form></td>
      </tr>
					  <tr>
					    <td>&nbsp;</td>
					    <td>&nbsp;</td>
      </tr>
					  <tr>
					     <td width="237" height="1087">&nbsp;</td>
					     <td width="531">&nbsp;</td>
					  </tr>
					</table>
  </div>
					
		<div id="footer"> <jsp:include page="footer.jsp" /> </div>
				
</div>
</body>
</html>