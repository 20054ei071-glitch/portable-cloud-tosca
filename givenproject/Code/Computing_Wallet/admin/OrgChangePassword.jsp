<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
	<head>
		<meta http-equiv="Content-Type"
			content="text/html; charset=iso-8859-1" />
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

		String ErrMgg = request.getParameter("Err");
		System.out.println("ErrMgg****************" + ErrMgg);
	%>
	<body
		onload="MM_preloadImages('image/menus.gif','image/menusf.gif','image/freea.gif','image/aboutb.gif')" 
onload="noBack();"
    onpageshow="if (event.persisted) noBack();" onunload="">
		<div id="fullpage">
			<div id="header">
				<jsp:include page="header.jsp" />
			</div>

			<div id="midtop">
				<div id="midtopee">
					<div id="blink">
						<a href="OrgAdminHandler.jsp" class="current">Home</a>
									</div>
				</div>
			</div>

			<div id="midcont">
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
							<form name="OrgChanPwd" method="post"
								action="ActionChangePwd.jsp" onsubmit="return validate();">
								<table width="525" cellspacing="2" cellpadding="2">
									<tr>
										<td colspan="3" align="center" class="topcon">
											Change New Password										</td>
									</tr>
									<tr><td colspan="3">&nbsp;</td></tr>
									<tr>
									  <td align="right" class="topcon">&nbsp;</td>
									  <td align="center">&nbsp;</td>
									  <td>&nbsp;</td>
									  <td>&nbsp;</td>
								  </tr>
									<tr>
										<td align="right" class="topcon">&nbsp;										</td>
										<td align="center">&nbsp;										</td>
										<%
												if (ErrMgg == null) {
												ErrMgg = "";
										%>
										<td>
											<%=ErrMgg%>										</td>
										<%
										} else {
										%>
										<td>
											<%=ErrMgg%>										</td>
										<%
										}
										%>
									</tr>
									<tr>
										<td align="right" class="topcon">
											Enter Old Password										</td>
										<td align="center"><strong>:</strong></td>
										<td>
											<label>
												<input name="oldpwd" type="password" id="oldpwd" />
											</label>										</td>
									</tr>
									<tr>
										<td align="right" class="topcon">
											Enter New Password										</td>
										<td align="center">	<strong>:</strong></td>
										<td><input name="newpwd" type="password" id="newpwd"/></td>
									</tr>
									<tr>
										<td align="right" class="topcon">
											Re Enter New Password										</td>
										<td align="center">
											<strong>:</strong>										</td>
										<td>
											<input name="renewpwd" type="password" id="renewpwd" />										</td>
									</tr>
									<tr><td colspan="3">&nbsp;</td></tr>
									<tr>
										<td width="162">&nbsp;</td>
										<td width="31">&nbsp;</td>
										<td width="316">
											<label>
												<input type="submit" name="Submit" value="Submit" />
											</label>										</td>
									</tr>
								</table>
							</form>
						</td>
					</tr>
					<tr> <td>&nbsp;</td> <td>&nbsp;</td></tr>
					<tr> <td width="237">&nbsp;</td><td width="531">&nbsp;</td>
					</tr>
				</table>
			</div>
			<div id="footer"><jsp:include page="footer.jsp" /></div>
		</div>
	</body>
</html>