

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1" />
	<script type="text/JavaScript" src="script/script.js"></script>	
	<link rel="stylesheet" href="CSS/style.css" type="text/css" />
<script language="javascript">
   function validate()
     {
	    if(document.AdminLogin.adminuser.value=="")
		{
       	   alert("Enter The Admin Name");
		   document.AdminLogin.adminuser.focus();
		   return false;
		}
		if(document.AdminLogin.adminpass.value=="")
		{
       	   alert("Enter The Admin Password");
		   document.AdminLogin.adminpass.focus();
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
					    <td valign="top">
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
						<table>
						 
						<tr><td width="517" height="270" valign="top"><table>
						  <tr>
						    <td width="362" valign="top"><h2>Example of Cloud Computing</h2>
				            <p align="justify">A simple example of cloud computing is webmail. Anyone can access their webmail   from anywhere in the world simply by knowing the web address of the webmail   service, there's no need to know the name of the server or an ip address or   anything else. <br />
				              <br />
The webmail provider takes on the job of making sure that there's enough disk   space and processing power to allow all their customers to store and retrieve   their mail on demand. The user doesn't have to worry about maintaining web   clients on their PC or, in the case of companies, local email servers. </p></td>
					        <td width="138"><img src="image/examplecloud.jpg" width="234" height="244" /></td>
						  </tr>
						  <tr>
						    <td colspan="2">&nbsp;</td>
					      </tr>
						  <tr>
						    <td colspan="2">&nbsp;</td>
					      </tr>
						  <tr><td colspan="2">&nbsp;</td>
						</tr></table></td>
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