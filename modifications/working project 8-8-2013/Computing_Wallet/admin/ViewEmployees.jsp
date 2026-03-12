<jsp:useBean id="mybean" class="Common.GetData"></jsp:useBean>
<%
 mybean.doPost(request,response);

%>


<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1" />
	<script type="text/JavaScript" src="script/script.js"></script>	
	<link rel="stylesheet" href="CSS/style.css" type="text/css" />
	
	<link rel="stylesheet" href="CSS/default.css" media="screen,projection" type="text/css" />
<link rel="stylesheet" href="CSS/lightbox.css" media="screen,projection" type="text/css" />

<!-- JavaScript -->
<script type="text/javascript" src="script/prototype.js"></script>
<script type="text/javascript" src="script/lightbox.js"></script>
		<SCRIPT type="text/javascript">
    window.history.forward();
    function noBack() { window.history.forward(); }
</SCRIPT>
	
	
<script language="javascript">
 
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
	  <tr><td colspan="2">&nbsp;</td></tr>
					  <tr>
					    <td>
						<table width="220">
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
						      <td width="212" align="center"><a href="ViewEmployees.jsp">View Employees</a><br /></td>
						   </tr>
						</table>
						</td>
					    <td valign="top"><table>
					      <tr>
					        <td colspan="5" align="center" class="topcon"><strong>View Employee In You Concern </strong></td>
				          </tr>
					      <tr align="center">
					        <td>Team ID  </td>
					        <td>Employee Name</td>
					        <td>Edit</td>
					        <td width="117">View</td>
				            <td width="92">Delete&nbsp;&nbsp; <br /></td>
					      </tr>
						  <%
						     mybean.viewOrganizationEmployee();
						    for(int i=0; i<mybean.emp_teamid.size(); i++)
							 {
						  %>
					      <tr align="center">
					        <td width="113"><%=mybean.emp_teamid.get(i)%></td>
				            <td width="135"><%=mybean.emp_name.get(i)%></td>
				            <td width="65"><a href="EditEmployeeDetails.jsp?emp_id=<%=mybean.e_id.get(i)%>">Edit</a></td>
				            <td><a href="ViewFullEmpDetails.jsp?emp_id=<%=mybean.e_id.get(i)%>" class="lbOn">Click Here</a></td>
					        <td><a href="DeleteEmpDetails.jsp?emp_id=<%=mybean.e_id.get(i)%>">Delete</a></td>
					      </tr>
						  <%
						  
						    }
						  %>
					      <tr>
					        <td colspan="5">&nbsp;</td>
				          </tr>
					      <tr><td colspan="5">&nbsp;</td>
					    </tr></table></td>
      </tr>
					  <tr>
					    <td><a href="ActionEmployeel.jsp">Activate Employees&nbsp; </a><br /></td>
					    <td>&nbsp;</td>
      </tr>
					  <tr>
					     <td width="219">&nbsp;</td>
					     <td width="545">&nbsp;</td>
					  </tr>
					</table>
  </div>
					
		<div id="footer"> <jsp:include page="footer.jsp" /> </div>
				
</div>
</body>
</html>