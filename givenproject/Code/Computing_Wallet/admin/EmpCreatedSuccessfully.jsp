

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
	    if(document.OrgChanPwd.oldpwd.value=="")
		{
       	   alert("Enter The Old Password");
		   document.OrgChanPwd.oldpwd.focus();
		   return false;
		}
		if(document.OrgChanPwd.newpwd.value=="")
		{
       	   alert("Enter The New Password");
		   document.OrgChanPwd.newpwd.focus();
		   return false;
		}
		if(document.OrgChanPwd.renewpwd.value=="")
		{
       	   alert("Enter The Re-Type Password");
		   document.OrgChanPwd.renewpwd.focus();
		   return false;
		}
		var a=document.OrgChanPwd.newpwd.value;
		var b=document.OrgChanPwd.renewpwd.value;
		
		if(a==b)
		{
		}
		else
		{
		  document.OrgChanPwd.newpwd.value="";
		  document.OrgChanPwd.renewpwd.value="";
		  document.OrgChanPwd.newpwd.focus();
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

   String ErrMgg=request.getParameter("Err");
   System.out.println("ErrMgg****************"+ErrMgg);
%>
<body  onload="MM_preloadImages('image/menus.gif','image/menusf.gif','image/freea.gif','image/aboutb.gif')" onload="noBack();"
    onpageshow="if (event.persisted) noBack();" onunload="">
<div id="fullpage">
       <div id="header"><jsp:include page="header.jsp" /></div> <div id="midtop">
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
					    <td align="right"><a href="AdminLogout.jsp">Logout</a></td>
      </tr>
					  <tr>
					    <td>
						<table width="238">
						   <tr bgcolor="#FFFFFF">
						     <td align="center">Organization Admin Process </td>
					      </tr>
						   <tr align="center">
						     <td><a href="OrgAdminHandler.jsp">Home</a></td>
					      </tr>
						   <tr align="center">
						     <td><a href="OrgChangePassword.jsp">Change Password </a></td>
					      </tr>
						   <tr align="center">
						     <td><a href="AddNewEmp.jsp">Add New Employees </a></td>
					      </tr>
						   <tr>
						      <td width="202">&nbsp;</td>
						   </tr>
						</table>
						</td>
					    <td valign="top">
					      <form name="OrgChanPwd" method="post" action="ActionChangePwd.jsp" onsubmit="return validate();"> 
					      <table width="525">
						  <tr>
					        <td width="509" align="center" class="topcon">Please Activate Employee Login Now <a href="ActionEmployeel.jsp">Click Here </a></td>
				          </tr></table></form></td>
      </tr>
					  <tr> <td>&nbsp;</td>  <td>&nbsp;</td>  </tr>
					  <tr> <td width="237">&nbsp;</td>  <td width="531">&nbsp;</td>  </tr>
					</table>
  </div>
					
		<div id="footer"> <jsp:include page="footer.jsp" /> </div>
				
</div>
</body>
</html>