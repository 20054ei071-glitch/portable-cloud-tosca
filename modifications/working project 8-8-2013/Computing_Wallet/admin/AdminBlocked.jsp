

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
		if(document.AdminLogin.role.value=="Select")
		{
       	   alert("Select The Role");
		   document.AdminLogin.role.focus();
		   return false;
		}
		return true;
	 }
</script>
</head>
<body  onload="MM_preloadImages('image/menus.gif','image/menusf.gif','image/freea.gif','image/aboutb.gif')">
<div id="fullpage">
       <div id="header"><jsp:include page="header.jsp" /></div>

													      
  <div id="midcont1" align="center" >
					
			<table width="482">
			   <tr>
			     <td width="174">&nbsp;</td>
			     <td width="296">&nbsp;</td>
		      </tr>
			   <tr>
			     <td colspan="2" align="center"><strong>Admin Blocked Your Account </strong></td>
		      </tr>
			   <tr>
			     <td colspan="2" align="center"><a href="index.jsp">Click Here</a> </td>
		      </tr>
			   <tr>
			     <td align="center">&nbsp;</td>
			     <td align="center"><a href="OrganizationAdminLogin.jsp"></a></td>
		      </tr>
	</table>
	    	 
			
		
		  
  </div>
					
		<div id="footer"> <jsp:include page="footer.jsp" /> </div>
				
</div>
</body>
</html>