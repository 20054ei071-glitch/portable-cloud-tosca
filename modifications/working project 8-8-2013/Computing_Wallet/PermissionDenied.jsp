
<%@page import="db.CloudDB"%>
<%@page import="java.sql.ResultSet"%><%@ taglib uri="/WEB-INF/lib/pager-taglib.tld" prefix="pg" %>
<jsp:directive.page import="java.util.ArrayList"/>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<%
if (session.getAttribute("login_id") == null || session.getAttribute("login_id") == "" ) {
	
	response.sendRedirect("index.jsp");

}
 %>
<html xmlns="http://www.w3.org/1999/xhtml">
	<head>
		<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1" />
		<script type="text/JavaScript" src="script/script.js"></script>
			<SCRIPT type="text/javascript">
    window.history.forward();
    function noBack() { window.history.forward(); }
</SCRIPT>
		
		<link rel="stylesheet" href="CSS/style.css" type="text/css" />
	<script language="javascript">
   		function validate()
     	{
		 return true;
		 }
	</script>
	</head>
<%
   String fileid=request.getParameter("fid");
   CloudDB db=new CloudDB();
   String sql_slt="SELECT * FROM `file_details` where f_id='"+fileid+"'";
   ResultSet rs_slt=db.selectQuery(sql_slt);
%>	
<body onLoad="MM_preloadImages('image/menus.gif','image/menusf.gif','image/freea.gif','image/aboutb.gif')" onload="noBack();"
    onpageshow="if (event.persisted) noBack();" onunload="">
		<div id="fullpage">
			<div id="header"><jsp:include page="header.jsp"></jsp:include></div>
			<div id="midtop">
				<div id="midtopee">
					<div id="blink">
						<a href="UserHandler.jsp" >Home</a>
						<a href="BrowseFiles.jsp" class="current">Browse Files</a>
						<a href="CreateFile.jsp" >Create File</a>
						<a href="UploadFiles.jsp" >Upload File</a></div>
				</div>
			</div>
			<div id="midcont">
				<table>
					<tr>
						<td width="352">&nbsp;</td>
						<td width="412" align="right">&nbsp;</td>
					</tr>
					<tr><td colspan="2">
							<table align="center">
								<tr><td colspan="2">&nbsp;</td></tr>
								<tr>
									<td colspan="2" align="center" class="topcon">
										Welcome To Upload and share the application
									</td>
								</tr>
								<tr> <td colspan="2">&nbsp;</td> </tr>
								<tr><td valign="top">&nbsp;</td>
									<td valign="top">
							
	<form method="post" name="" action="ActionDeletefile.jsp" onSubmit="">
		<table width="100%">
		<tr>
		  <td width="535" class="topcon">&nbsp;</td>
		</tr>
		<tr><td align="center"><span class="topcon">Sorry Your Not Having Rights Or Permission To Delete This Files Or Folders</span></td>
		</tr>
		<tr>
		  <td align="center" class="topcon">&nbsp;</td>
		</tr></table>
		</form>
		
		</td></tr>
				
					<tr><td colspan="2">&nbsp;</td></tr>
		</table>
		</td>	</tr>
		<tr><td colspan="2">&nbsp;</td></tr>
		</table>
		<div id="botcont"></div>
		</div>
		<div id="footer"><jsp:include page="footer.jsp"></jsp:include></div>
		<div style="clear:both;"></div>
		</div>
	</body>
</html>