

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
       <div id="header"><jsp:include page="header.jsp" /></div>
     
                               <div id="midtop">
									 <div id="midtopee">
									     <div id="blink">
										    <a href="#" class="current">Home</a>
																		     </div>
								     </div>
							   </div>
													      
  <div id="midcontbody">
  <table>
					  <tr>
					    <td>&nbsp;</td>
					    <td align="right">&nbsp;</td>
      </tr>
	  <tr>
	   <tr bgcolor="#FFFFFF">
	  <td colspan="2">&nbsp;Admin Process<br /></td></tr>
					  <tr>
					    <td valign="top">
						<table width="236" align="center" height="175">
						    <tr align="center">
						     <td><a href="AddNewOrganization.jsp">Add New Organization </a></td>
					      </tr>
						  <tr><td>&nbsp;</td></tr>
						    					   <tr align="center">
						     <td><a href="ViewOrganization.jsp">View Organization</a></td>
						    
							 
   					      </tr>
						    <tr><td>&nbsp;</td></tr> 					      
						    <td align="center"><a href="BlockAccountDetails.jsp">Block The Account </a></td>
   					      </tr>   
													    	
						   <tr>
						
						   <td align="center"> <a href="ActionMail.jsp">Activate The Account</a></td>
						   </tr>
						</table>
						</td>
					    <td valign="top">
						<table>
						<tr><td width="231"><img src="image/cloud-computing-admin.png" width="225" height="176" /></td>
						  <td width="287">&nbsp;</td>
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