
<%@page import="db.CloudDB"%>
<%@page import="java.sql.ResultSet"%>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1" />
	<script type="text/JavaScript" src="script/script.js"></script>	
	<link rel="stylesheet" href="CSS/style.css" type="text/css" />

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
		return true;
	 }
</script>
</head>
<%
String username="";
String password="";
String activationkey="";
//String website="";
//String mail="";
//String org_adminnam="";

if(session.getAttribute("login_id")==null ||session.getAttribute("login_id")=="" )
{
   response.sendRedirect("index.jsp");
  }

String o_id=request.getParameter("org_id");

CloudDB db=new CloudDB();

String sql_slt="SELECT username,password,activationkey FROM `login_details` where username='"+session.getAttribute("login_id")+"'";

ResultSet rs_slt=db.selectQuery(sql_slt);


while(rs_slt.next())
{
	username=rs_slt.getString(3);
	password=rs_slt.getString(4);
	activationkey=rs_slt.getString(7);

}

%>
<body  onload="MM_preloadImages('image/menus.gif','image/menusf.gif','image/freea.gif','image/aboutb.gif')">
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
					    <td valign="top">
						<table width="232" align="center">
						   <tr bgcolor="#FFFFFF">
						     <td align="center">Admin Process </td>
					      </tr>
						  <tr><td>&nbsp;</td></tr>
						   <tr align="center">
						     <td><a href="AddNewOrganization.jsp">Add New Organization </a></td>
   					      </tr>
						     <tr><td colspan="3">&nbsp;</td></tr>  					      
						     					   <tr align="center">
						     <td><a href="ViewOrganization.jsp">View Organization</a></td>
   					      </tr>   
						    <tr><td colspan="3">&nbsp;</td></tr>
						   <tr>
						      <td align="center"><a href="BlockAccountDetails.jsp">Block The Account </a></td>
						   </tr>
						     <tr><td colspan="3">&nbsp;</td></tr>
						</table>						</td>
					    <td valign="top">
					     <form name="EditOrganization" action="ActionEditOrganizDetails.jsp" method="post" onsubmit="return validate();">
					     <table>
						  
					      <tr class="topcon">
					        <td colspan="3" align="center">Activation Key<br /></td>
				          </tr>
						 <tr><td colspan="3">&nbsp;</td></tr>
						 	      <tr>
						 	        <td align="right">UserName </td>
						 	        <td align="center"><strong>:</strong></td>
						 	        <td><label>
						 	          <input name="orgname" type="text" id="orgname" value="<%=username%>"/>
						 	        </label></td>
			 	          </tr>
						 	      <tr>
						 	        <td align="right">Password</td>
						 	        <td align="center"><strong>:</strong></td>
						 	        <td><input name="org_add" type="text" id="org_add" value="<%=password%>" /></td>
			 	          </tr>
						 	      <tr>
						 	        <td align="right">Activation Key<br /></td>
						 	        <td align="center"><strong>:</strong></td>
						 	        <td><input name="organcontnum" type="text" id="organcontnum" value="<%=activationkey%>" /></td>
			 	          </tr>
						 	      
						 	      <tr>
						 	        <td width="174" align="center"><label>
						 	       <a href="ViewOrganization.jsp" ><input type="button" name="Button" value="return" /></a>
						 	        </label></td>
			 	                    <td width="14">&nbsp;</td>
			 	                    <td width="307" align="center"><label>
			 	                      <input type="hidden" name="org_id" value="" />
			 	                      <input type="submit" name="Submit2" value="Update" />
			 	                    </label></td>
				 	      </tr>
						 	      <tr><td colspan="3">&nbsp;</td>
					    </tr></table></form></td>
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