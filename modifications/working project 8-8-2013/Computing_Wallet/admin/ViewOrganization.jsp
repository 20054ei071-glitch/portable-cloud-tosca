
<jsp:useBean id="mybean" class="Common.GetData">
<%
  mybean.doPost(request,response);
  mybean.getOrganizationDetails();
%>
</jsp:useBean>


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
   function view(id)
     {
	    var value=id;
	    alert("The Value is"+value);
	    location.href="ViewCompanyDetails.jsp?id="+value;
	 }
    
</script>
</head>
<%
if(session.getAttribute("login_id")==null ||session.getAttribute("login_id")=="" )
{
   response.sendRedirect("index.jsp");
  }

%>
<body  onload="MM_preloadImages('image/menus.gif','image/menusf.gif','image/freea.gif','image/aboutb.gif')" 
onload="noBack();"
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
					  <tr>
					    <td>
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
						</table>						</td>
					    <td valign="top"><table>
					      <tr class="topcon">
					        <td colspan="3" align="center">View Organization List</td>
				          </tr>
					      <tr align="center" bgcolor="#FFFFFF">
					        <td>Organization ID</td>
					        <td>Organization Name </td>
					        <td>View/Edit/Delete</td>
				          </tr>
						  <%
						     for(int i=0; i<mybean.organ_id.size();i++)
							   {
						  %>
					      <tr align="center">
					        <td width="111"><%=mybean.organ_id.get(i)%></td>
				            <td width="227"><%=mybean.organ_name.get(i)%></td>
				            <td width="169"><a href="javascript:view(<%=mybean.organ_id.get(i)%>)">View</a>/Edit/Delete</td>
					      </tr>
						  <%
						    }
						  %>
					      <tr>
					        <td colspan="3">&nbsp;</td>
				          </tr>
					      <tr>
					        <td colspan="3">&nbsp;</td>
				          </tr>
					      <tr><td colspan="3">&nbsp;</td>
					    </tr></table></td>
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