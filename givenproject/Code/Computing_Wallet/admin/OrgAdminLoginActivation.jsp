<%
   String ActivateKey=request.getParameter("key");
%>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1" />
		<SCRIPT type="text/javascript">
    window.history.forward();
    function noBack() { window.history.forward(); }
</SCRIPT>
	<script type="text/JavaScript" src="script/script.js"></script>	
	<link rel="stylesheet" href="CSS/style.css" type="text/css" />
</head>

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
   <form  name="OrgAdminActivate" method="post" action="ActionOrgAdminActivate.jsp" onsubmit="">
   <table width="47%" style="border-color:#FF0000"> 
    
	<tr>
	  <td width="86%" height="25" class="topcon"><img src="image/mailactivate.jpg" width="358" height="215" /></td>
	  </tr>
	 
	<tr>  <td height="25" align="center" class="topcon">
	  <input type="submit" name="Submit" value="Click Here To Activate" />
	  <input type="hidden" name="keyActivate" value="<%=ActivateKey%>" />
	  </td>
       </tr>
	  
	<tr>
	  <td height="24" align="center" class="topcon">&nbsp;</td>
    </tr>
   </table>
   </form>
  </div>		
  <div id="footer"> <jsp:include page="footer.jsp" /> </div>
				
</div>
</body>
</html>