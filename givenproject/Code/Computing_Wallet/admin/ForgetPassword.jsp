<%
   String ActivateKey=request.getParameter("key");
%>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1" />
	<script type="text/JavaScript" src="script/script.js"></script>	
	<script language="javascript" src="script/trim.js"></script>
	<link rel="stylesheet" href="CSS/style.css" type="text/css" />
</head>
<script language="javascript">
  function validate()
    {
	   if(document.orgadminrecpwd.txtmail.value=="")
	   {
	     document.getElementById("ErrMsg").innerHTML="Enter The Mail ID";
		 document.orgadminrecpwd.txtmail.value="";
		 document.orgadminrecpwd.txtmail.focus();
		 return false;
	   }
	   if(!isEmail(document.orgadminrecpwd.txtmail.value))
	   {
	     document.getElementById("ErrMsg").innerHTML="InValid Mail ID";
		 document.orgadminrecpwd.txtmail.value="";
		 document.orgadminrecpwd.txtmail.focus();
		 return false;
	   }
	   return true;
	}
</script>
<%
   String mess=request.getParameter("msg");
%>
<body  onload="MM_preloadImages('image/menus.gif','image/menusf.gif','image/freea.gif','image/aboutb.gif')">
<div id="fullpage">
       <div id="header"><jsp:include page="header.jsp" /></div> <div id="midtop">
									 <div id="midtopee">
									     <div id="blink">
										    <a href="#" class="current">Home</a>
											
									     </div>
								     </div>
							   </div>
													      
  <div id="midcont1" align="center" >
   <form  name="orgadminrecpwd" method="post" action="ActOrgRecoverPwd.jsp" onsubmit="return validate();">
   <table width="47%" style="border-color:#FF0000"> 
    
	<tr>
	  <td height="25" colspan="2" align="center" class="topcon"><strong>Recover Your Password </strong></td>
	  </tr>
	 
	<tr>
	  <%
	     if(mess==null)
		 {
	  %>
	  <td height="25" colspan="2" align="right" class="topcon">&nbsp;</td>
	  <%
	    }
		else
		{
	  %>
	  <td height="25" colspan="2" align="right" class="topcon"><%=mess%></td>
	  <%
	    }
	  %>
	  </tr>
	<tr>
	  <td height="25" colspan="2" align="right" class="topcon"><div id="ErrMsg" align="center"></div></td>
	  </tr>
	<tr>
	  <td height="25" align="right" class="topcon"><strong>Enter Your Mail ID</strong></td>
	  <td align="left" class="topcon"><input name="txtmail" type="text" id="txtmail" /></td>
	  </tr>
	<tr>
	  <td height="25" align="left" class="topcon">&nbsp;</td>
	  <td align="left" class="topcon"><label>
	    <input type="submit" name="Submit" value="Get New Password" />
	  </label></td>
	  </tr>
	<tr>  <td width="46%" height="25" align="left" class="topcon"><p>&nbsp;</p>
	  </td>
       <td width="54%" align="left" class="topcon"><label></label></td>
	</tr>
	  
	<tr>
	  <td height="24" colspan="2" align="right" class="topcon">&nbsp;</td>
    </tr>
   </table>
   </form>
  </div>		
  <div id="footer"> <jsp:include page="footer.jsp" /> </div>
				
</div>
</body>
</html>