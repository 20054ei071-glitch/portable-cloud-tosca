<jsp:useBean id="mybean" class="Common.GetData"></jsp:useBean>
<%
 mybean.doPost(request,response);
mybean.viewDeletedFiles();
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
						     <td align="center"><a href="DeletedFilesView.jsp">Deleted Files Views </a></td>
					      </tr>
						   <tr>
						      <td width="212" align="center"><a href="ViewEmployees.jsp">View Employees </a></td>
						   </tr>
						</table>
						</td>
					    <td valign="top"><table style="border:#FF0000 1px solid;">
					      <tr>
					        <td colspan="5" align="center" class="topcon"><strong>View Deleted Files From Your Concern </strong></td>
				          </tr>
					      <tr align="center" bgcolor="#FFFFFF">
					        <td>File ID </td>
					        <td>File Name </td>
					        <td width="234">Mode</td>
					        
				           
					      </tr>
						  <%
						    
						    for(int i=0; i<mybean.del_fileid.size(); i++)
							 {
						  %>
						  <tr>
					        <td colspan="5">&nbsp;</td>
				          </tr>
					      <tr align="center">
					        <td width="113"><%=mybean.del_fileid.get(i)%></td>
				            <td width="135"><%=mybean.del_filename.get(i)%></td>
				            
				            <td><a href="RestoreDeleteFiles.jsp?fileid=<%=mybean.del_fileid.get(i)%>">Restore</a></td>
					        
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
					    <td>&nbsp;</td>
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