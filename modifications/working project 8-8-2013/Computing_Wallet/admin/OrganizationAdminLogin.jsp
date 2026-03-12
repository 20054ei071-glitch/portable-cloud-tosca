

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
<%
   String msy=request.getParameter("val");
   System.out.println("Tha val is****************"+msy);
%>
<body  onload="MM_preloadImages('image/menus.gif','image/menusf.gif','image/freea.gif','image/aboutb.gif')" 
onload="noBack();"
    onpageshow="if (event.persisted) noBack();" onunload="">
<div id="fullpage">
       <div id="header"><jsp:include page="header.jsp" /></div> <div id="midtop">
									 <div id="midtopee">
									     <div id="blink">
										    <a href="#" class="current">Home</a>
										
									     </div>
								     </div>
							   </div>
													      
  <div id="midcont1" align="center" >
   <form  name="AdminLogin" method="post" action="ActionOrgAdminLogin.jsp" onsubmit="return validate();">
   <table width="47%" style="border-color:#FF0000"> 
    <%
	   if(msy==null)
	     {
		    msy="";
	%>
	<tr>
	  <td height="25" colspan="2" class="topcon">&nbsp;</td>
	  </tr>
	  <%
	    }
		else
		{
	  %>
	<tr>  <td height="25" colspan="2" align="center" class="topcon"><%=msy%></td>
       </tr>
	   <%
	     }
	   %>
	<tr>
	  <td height="24" colspan="2" align="center" class="topcon">Welcome to Organization Admin </td>
    </tr>
	<tr>
	  <td width="43%" height="24" align="center"><span class="topcon">Admin</span></td>
	  <td width="43%" align="center"><span class="topcon">&nbsp;Password</span></td>
    </tr>
	<tr>
     <td height="35">&nbsp;
       <input name="adminuser" type="text" id="adminuser" size="30"/></td>
     <td>&nbsp;<input name="adminpass" type="password" id="adminpass" size="30" /></td>
    </tr>
    <tr>
      <td height="33" class="topconb">&nbsp;</td>
      <td><a href="ForgetPassword.jsp">Click Here</a> For New Password </td>
    </tr>
    <tr>
     <td height="33" class="topconb"><input type="hidden" name="key" value="2" /></td>
     <td><label>
         <input type="image" src="image/login.jpg" name="Submit" value="Submit" />
         </label></td>
    </tr>
   </table>
      <a href="/Computing_Wallet/admin/index.jsp">Admin Login</a><br/>
   <a href="/Computing_Wallet/index.jsp">Employee Login </a>
   </form>
  </div>		
  <div id="footer"> <jsp:include page="footer.jsp" /> </div>
				
</div>
</body>
</html>