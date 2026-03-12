<%@ taglib uri="/WEB-INF/lib/pager-taglib.tld" prefix="pg" %>
<jsp:directive.page import="java.util.ArrayList"/>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<jsp:useBean id="mybean" class="Common.GetData"></jsp:useBean>
<%
if (session.getAttribute("login_id") == null || session.getAttribute("login_id") == "" ) {
	
	response.sendRedirect("index.jsp");

}

mybean.doPost(request,response);
System.out.println("rhfhfhf2");

mybean.getBrowseFiles();
ArrayList flid=mybean.fileID;
ArrayList flname=mybean.fileName;
ArrayList dateup=mybean.dateUpload;
ArrayList fltype=mybean.filetype;

 %>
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
   		function validate()
     	{
		 return true;
		 }
	</script>
	</head>
	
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
			<pg:pager maxPageItems="5">						
	<form method="post" name="browsefile" action="ActionBrowseFile.jsp" onSubmit="return validate();">
		<table width="100%">
		<tr>
		  <td width="535" class="topcon">Browse  Files </td>
		</tr>
		<tr><td>&nbsp;</td></tr>
		<tr><td>
		<table width="99%" align="center" style="border:#AE5700 1px solid;">
         <tr align="center" bgcolor="#43AA37">
         <td width="8%" >S.Id</td>
         <td width="27%" > File Name </td>
		  <td width="22%">View / Download</td>
         <td width="23%" >Uploaded On </td>
         <td width="12%">File Type </td> 
         <%
         if(mybean.delpermit)
         {
          %>
         <td width="8%">Delete</td>
         <%} %>
         </tr>
		 <tr><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td>
		   <td>&nbsp;</td>
		 </tr>
           <% 
          for(int i=0;i<flid.size();i++){%>              
          <pg:item>               
         <tr align="center"> 
         <td><%=i+1%>.</td><td>&nbsp;&nbsp;&nbsp;<a href="ViewFileDetails.jsp?fid=<%=flid.get(i)%>"><%=flname.get(i) %></a></td>
		 <td><a href="ViewFileDetails.jsp?fid=<%=flid.get(i)%>">View</a>&nbsp;/&nbsp;
		  <%
         if(mybean.downpermit)
         {
          %>
		 <a href="DownloadFile.jsp?fid=<%=flid.get(i)%>">Download</a>
		 <%} %>
		 </td>
         <td><%=dateup.get(i) %></td><td><%=fltype.get(i) %></td>
          <%
         if(mybean.delpermit)
         {
          %>
           <td><a href="DeleteFile.jsp?fid=<%=flid.get(i)%>">Delete</a></td>
           <%} %>
         </tr>
		 </pg:item>
         <%}%>
         
         <tr>
           <td>&nbsp;</td>
           <td>&nbsp;</td>
           <td>&nbsp;</td>
           <td>&nbsp;</td>
           <td>&nbsp;</td>
           <td>&nbsp;</td>
         </tr>
         <tr><td>&nbsp;</td><td>&nbsp;</td>
         <td align="right"> 
        </td>
         <td align="right"><pg:index>
           <pg:prev><a href="<%= pageUrl%>"><font color="#FF0000"  ><b>Prev</b></font></a> </pg:prev>
           <pg:pages> <a href="<%= pageUrl %>"><b><font color="#27577E"><%=pageNumber %></font></b></a> </pg:pages>
           <pg:next> <a href="<%= pageUrl %>"><font color="#FF0000"  ><b>Next</b></font></a> </pg:next>
         </pg:index></td>
         <td align="right">&nbsp;</td>
         <td align="right">&nbsp;</td>
         </tr>
        </table>
        </td></tr></table>
		</form>
		</pg:pager>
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