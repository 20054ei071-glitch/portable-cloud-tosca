<jsp:useBean id="mybean" class="Common.GetData"></jsp:useBean>
<%
  mybean.doPost(request,response);
  mybean.getOrganizationStatus();
%>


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
   function change(emp)
     {
	      alert("Emp_id is"+emp);
		  var emp_id=emp;
		  
		   location.href="ChangeOrganizationStatus.jsp?emp="+emp_id;
	 }
</script>
</head>
<%
if(session.getAttribute("login_id")==null ||session.getAttribute("login_id")=="" )
{
   response.sendRedirect("index.jsp");
  }
%>
<body  onload="MM_preloadImages('image/menus.gif','image/menusf.gif','image/freea.gif','image/aboutb.gif')" onload="noBack();"
    onpageshow="if (event.persisted) noBack();" onunload="">
<div id="fullpage">
       <div id="header"><jsp:include page="header.jsp" /></div>
     
                               <div id="midtop">
									 <div id="midtopee">
									     <div id="blink">
										    <a href="AdminHandler.jsp" class="current">Home</a>
																				     </div>
								     </div>
							   </div>
													      
  <div id="midcontbody">
  <table>
					  <tr>
					    <td>&nbsp;</td>
					    <td align="right">&nbsp;</td>
      </tr>
	  <tr><td colspan="2">&nbsp;</td></tr>
					  <tr>
					    <td >
						<table width="230" align="center">
						   <tr bgcolor="#FFFFFF">
						     <td align="center">Admin Process </td>
					      </tr>
						  <tr><td>&nbsp;</td></tr>
						   <tr align="center">
						     <td><div align="center"><a href="AddNewOrganization.jsp">Add New Organization </a></div></td>
							 
						     					      </tr>
						    <tr><td>&nbsp;</td></tr> 					      
						     					   <tr align="center">
						     <td><div align="center"><a href="ViewOrganization.jsp">View Organization</a></div></td>
						     					      </tr>   
													   <tr><td>&nbsp;</td></tr> 	
						   <tr>
						      <td align="center"><div align="center"><a href="BlockAccountDetails.jsp">Block The Account </a></div></td>
						   </tr>
						</table>
						</td>
					    <td valign="top"><table>
					      <tr>
					        <td colspan="4" align="center" class="topcon">View Account Deatils </td>
				          </tr>
					      <tr align="center" bgcolor="#FFFFFF" class="topcon">
					        <td width="84">Organization ID </td>
					        <td width="269">Organization Name </td>
					        <td width="75">Status</td>
				            <td width="75">Change</td>
					      </tr>
						   <%
						      for(int i=0; i<mybean.stat_orgid.size();i++)
							    {
						   %>
					      <tr align="center" class="topcon">
					        <td><%=mybean.stat_orgid.get(i)%></td>
				            <td><%=mybean.stat_orgnam.get(i)%></td>
				            <td><%=mybean.stat_orgstat.get(i)%></td>
					        <td><a href="javascript:change(<%=mybean.stat_empid.get(i)%>)">Change</a></td>
					      </tr>
						  <%
						     System.out.println("Value is display"+mybean.stat_empid.get(i));
						    }
						  %>
					      <tr><td colspan="4">&nbsp;</td>
					    </tr></table></td>
      </tr>
					  <tr>
					    <td>&nbsp;</td>
					    <td>&nbsp;</td>
      </tr>
					  <tr>
					     <td width="218">&nbsp;</td>
					     <td width="550">&nbsp;</td>
					  </tr>
					</table>
  </div>
					
		<div id="footer"> <jsp:include page="footer.jsp" /> </div>
				
</div>
</body>
</html>