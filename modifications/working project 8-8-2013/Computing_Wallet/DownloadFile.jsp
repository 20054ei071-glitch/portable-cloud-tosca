<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<jsp:useBean id="mybean" class="Common.GetData"></jsp:useBean>
<html xmlns="http://www.w3.org/1999/xhtml">
	<head>
		<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1" />
		<script type="text/JavaScript" src="script/script.js"></script>
		<link rel="stylesheet" href="CSS/style.css" type="text/css" />
	<script language="javascript">
   function validate()
     {
	 if(!(document.downloadfile.radiobutton[0].checked) 
	 && !(document.downloadfile.radiobutton[1].checked) && !(document.downloadfile.radiobutton[2].checked))
		  {
		     alert("Pick Any File Format You wise To Download");
			  return false;
		  }
		return true;
	 }
</script>
	</head>
	<%
	if (session.getAttribute("login_id") == null || session.getAttribute("login_id") == "" ) {
	
				response.sendRedirect("index.jsp");

		}
		System.out.println("rhfhfhf2");
		mybean.doPost(request,response);
		
		String flid=request.getParameter("fid");
		mybean.getFileDetails(flid);
		
		String flname=mybean.fileName1;
		String dateup=mybean.dateUpload1;
		String fltype=mybean.filetype1;
		String empID=mybean.empID1;
		String empName=mybean.empName1;
						
	%>
<body onload="MM_preloadImages('image/menus.gif','image/menusf.gif','image/freea.gif','image/aboutb.gif')">
		<div id="fullpage">
			<div id="header"><jsp:include page="header.jsp"></jsp:include></div>
			<div id="midtop">
				<div id="midtopee">
					<div id="blink">
						<a href="UserHandler.jsp" class="current">Home</a>
											</div>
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
									<td height="36" colspan="2" align="center" class="topcon">
										Welcome To Upload and share the application									</td>
								</tr>
								<tr> <td colspan="2">&nbsp;</td> </tr>
								<tr><td valign="top">&nbsp;</td>
									<td valign="top">
	<form method="post" name="downloadfile" 
	    action="ActionDownloadFile.jsp" onsubmit="return validate();">
		<table width="100%">
		<tr> <td width="535" class="topcon">Download the File </td></tr>
		<tr><td>&nbsp;</td></tr>
		<tr>
		  <td>File Details: </td>
		</tr>
		<tr><td><table width="100%" border="1">
          <tr>
            <td width="35%"><div align="right">File Name </div></td>
            <td width="2%"><strong>:</strong></td>
            <td width="63%"><%=flname %></td>
          </tr>
          <tr>
            <td><div align="right">Uploaded On </div></td>
            <td><strong>:</strong></td>
            <td><%=dateup %></td>
          </tr>
          <tr>
            <td><div align="right">Uploaded By  </div></td>
            <td><strong>:</strong></td>
            <td><%=empName %> &nbsp;&nbsp;&nbsp;Emp ID: <%=empID %></td>
          </tr>
		  <tr>
		    <td><div align="right">File Type </div></td>
            <td><strong>:</strong></td>
            <td><%=fltype %></td>
		  </tr>	
        </table></td></tr>
		<tr><td>
		<%
		System.out.println("fltype : "+fltype);
		if(fltype.equals(".doc")||fltype.equals(".pdf")||fltype.equals(".txt"))
		{
		 %>
		<table width="100%" border="0">
          <tr>
            <td align="center"><label>
             
                <input name="radiobutton" type="radio" value="doc" />
                .doc
            </label></td>
            <td align="center"><label>
                <input name="radiobutton" type="radio" value="pdf" />
                pdf
            </label></td>
			<td align="center"><label>
			    <input name="radiobutton" type="radio" value="txt" />
			    txt
			</label></td>
          </tr>
        </table>
        <%}
        else
        {
         %>
          <table width="100%" border="0">
          <tr>
            <td align="center"><label>
             
                <input name="radiobutton" type="radio" value="png" />
                png
            </label></td>
            <td align="center"><label>
                <input name="radiobutton" type="radio" value="jpg" />
                jpg
            </label></td>
            <td align="center"><label>
                <input name="radiobutton" type="radio" value="gif" />
                gif
            </label></td>
			</tr>
        </table>
        <%} %>
        </td></tr>
		<tr><td><input type="hidden" name="flid" value="<%=flid %>" /></td></tr>
		<tr><td align="center"><label>
		  <input type="submit" name="Submit" value="Download" />
		</label></td></tr>
		</table>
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