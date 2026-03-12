
<%@page import="db.CloudDB"%>
<%@page import="java.sql.ResultSet"%><jsp:useBean id="mybean" class="Common.GetData">
<%
  mybean.doPost(request,response);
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
      
</script>
</head>
<%
String org_name="";
String org_add="";
String contactnum="";
String website="";
String mail="";
String org_adminnam="";

if(session.getAttribute("login_id")==null ||session.getAttribute("login_id")=="" )
{
   response.sendRedirect("index.jsp");
  }

String o_id=request.getParameter("id");

CloudDB db=new CloudDB();

String sql_slt="SELECT * FROM `org_details` where org_id='"+o_id+"'";

ResultSet rs_slt=db.selectQuery(sql_slt);


while(rs_slt.next())
{
	org_name=rs_slt.getString(2);
	org_add=rs_slt.getString(3);
	contactnum=rs_slt.getString(4);
	website=rs_slt.getString(6);
	mail=rs_slt.getString(7);
	org_adminnam=rs_slt.getString(8);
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
										    <a href="index.html" class="current">Home</a>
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
						     	<tr><td>&nbsp;</td></tr>				      
						     					   <tr align="center">
						     <td><a href="ViewOrganization.jsp">View Organization</a></td>
   					      </tr>   
						   <tr>
						      <td width="202">&nbsp;</td>
						   </tr>
						</table>						</td>
					    <td valign="top">
					      <form name="ViewOrganization" action="EditOrganizationDetails.jsp" method="post" onsubmit="">
					      <table>
					      <tr class="topcon">
					        <td colspan="3" align="center">View Organization List</td>
				          </tr>
						 <tr><td colspan="3">&nbsp;</td></tr>
						 	      <tr>
						 	        <td align="right">Organization Name </td>
						 	        <td align="center"><strong>:</strong></td>
						 	        <td><%=org_name%></td>
			 	          </tr>
						 	      <tr>
						 	        <td align="right">Address</td>
						 	        <td align="center"><strong>:</strong></td>
						 	        <td><%=org_add%></td>
			 	          </tr>
						 	      <tr>
						 	        <td align="right">Phone/MobileNumber</td>
						 	        <td align="center"><strong>:</strong></td>
						 	        <td><%=contactnum%></td>
			 	          </tr>
						 	      <tr>
						 	        <td align="right">WebSite</td>
						 	        <td align="center"><strong>:</strong></td>
						 	        <td><%=website%></td>
			 	          </tr>
						 	      <tr>
						 	        <td align="right">Mail</td>
						 	        <td align="center"><strong>:</strong></td>
						 	        <td><%=mail%></td>
			 	          </tr>
						 	      <tr>
						 	        <td align="right">Organization Admin Name </td>
						 	        <td align="center"><strong>:</strong></td>
						 	        <td><%=org_adminnam%></td>
			 	          </tr>
						 	      <tr>
						 	        <td>&nbsp;</td>
						 	        <td>&nbsp;</td>
						 	        <td>&nbsp;</td>
			 	          </tr>
						 	      <tr>
						 	        <td width="174" align="center"><label>
						 	       <a href="ViewOrganization.jsp" ><input type="button" name="Button" value="return" /></a>
						 	        </label></td>
			 	                    <td width="14">&nbsp;</td>
			 	                    <td width="307" align="center"><label>
			 	                      <input type="submit" name="Submit2" value="Edit" /><input type="hidden" name="org_id" value="<%=o_id%>" />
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