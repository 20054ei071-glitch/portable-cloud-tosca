
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html>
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
	    if(document.Userlogin.userid.value=="")
		 {
		   alert("Enter The User ID");
		   document.Userlogin.userid.focus();
		   return false;
		 }
		 if(document.Userlogin.userpass.value=="")
		 {
		   alert("Enter The Password");
		   document.Userlogin.userpass.focus();
		   return false;
		 }
		 return true
	 }
	</script>
	
</head>
<body  onload="MM_preloadImages('image/menus.gif','image/menusf.gif','image/freea.gif','image/aboutb.gif')" 
onload="noBack();"
    onpageshow="if (event.persisted) noBack();" onunload="">
<div id="fullpage">
       <div id="header"><jsp:include page="header.jsp" /></div>
  
			<div id="midcont1" align="center" >
			<div id="topitem"  >
			<a href="/Computing_Wallet/admin/index.jsp">Admin Login</a>
	<form  name="Userlogin" method="post" action="LoginCheck.jsp" onsubmit="return validate();">
			 <table width="100%"  border="0">
				<tr><td>&nbsp;</td>
             	  <td width="47%" height="23"  class="topcon">&nbsp;Username</td>
				  <td>&nbsp;</td>
                  <td colspan="2" class="topcon">&nbsp;Password</td>
            	</tr>
	            <tr><td>&nbsp;</td>
                  <td height="29" >
                  <input name="userid" type="text" id="userid" size="30"/></td>
				  <td>&nbsp;</td>
                  <td colspan="2"><input name="userpass" type="password" id="userpass" size="30" /></td>
                </tr>
                <tr><td>&nbsp;</td>
                  <td class="topconb" height="23" >&nbsp;</td>
				  <td>&nbsp;</td>
                  <td width="24%">
                  <input type="image" src="image/login.jpg" name="Submit" value="Submit" />                 </td>
                  <td width="29%"><input type="hidden" name="key" value="<%=3%>" /></td>
                </tr>
           	 </table>
	  </form>
	  
		  </div>
		  </div>
		<div id="footer"> <jsp:include page="footer.jsp" /> </div>				
</div>
</body>
</html>