
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html>
<head>
	<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1" />
	<script type="text/JavaScript" src="script/script.js"></script>	
	<link rel="stylesheet" href="CSS/style.css" type="text/css" />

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
<body  onload="MM_preloadImages('image/menus.gif','image/menusf.gif','image/freea.gif','image/aboutb.gif')">
<div id="fullpage">
       <div id="header"><jsp:include page="header.jsp" /></div>
  
			<div id="midcont1" align="center" >
			<div id="topitem"  >
	<form  name="Userlogin" method="post" action="ActionUserLogin.jsp" onsubmit="return validate();">
	 <table width="459">
	    <tr>
	      <td align="center"><strong class="topcon">Please Check Your Mail For Login Activation </strong></td>
	      </tr>
	    <tr>
		   <td width="451" align="center"><a href="index.jsp">Click Here</a> For Main Page </td>
		</tr>
	 </table>
	</form>
	  
		  </div>
		  </div>
		<div id="footer"> <jsp:include page="footer.jsp" /> </div>				
</div>
</body>
</html>