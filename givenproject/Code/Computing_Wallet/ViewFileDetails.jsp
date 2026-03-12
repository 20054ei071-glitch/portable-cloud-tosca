<jsp:directive.page import="fileConv.TXTConv"/>
<jsp:directive.page import="fileConv.PDFConv"/>
<jsp:directive.page import="fileConv.DOCConv"/>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<jsp:useBean id="mybean" class="Common.GetData"></jsp:useBean>
<html xmlns="http://www.w3.org/1999/xhtml">
	<head>
		<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1" />
		<script type="text/JavaScript" src="script/script.js"></script>
		<link rel="stylesheet" href="CSS/style.css" type="text/css" />
		<SCRIPT type="text/javascript">
    window.history.forward();
    function noBack() { window.history.forward(); }
</SCRIPT>	

	</head>
	<%
	if (session.getAttribute("login_id") == null || session.getAttribute("login_id") == "") {
			response.sendRedirect("index.jsp");
		}
		mybean.doPost(request,response);
	%>
<body onLoad="MM_preloadImages('image/menus.gif','image/menusf.gif','image/freea.gif','image/aboutb.gif')" onload="noBack();"
    onpageshow="if (event.persisted) noBack();" onunload="">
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
			<tr><td width="352">&nbsp;</td>
				<td width="412" align="right">&nbsp;</td>
			</tr>
			<tr>
		<td valign="top" colspan="2">
		<form method="post" name="browsefile" onSubmit="">
		<table width="100%">
		<tr><td>&nbsp;</td></tr>
		<tr><td align="center">
			
		<%
			String fileID=request.getParameter("fid");
			String url=application.getRealPath("")+mybean.getFileUrl(fileID);
		    String fileFormat=url.substring(url.lastIndexOf(".")+1);
		    String text="";
		    String url1= mybean.getFileUrl(fileID) ;
		    url1=url1.substring(1);
		    //url1=url1.substring(1);
		 //   String url2[]=url1.split("\\");
		 //   url1="";
		//    for(int k=0;k<url2.length;k++)
		//     url1=url1+"/"+url2[k];
		    int i=0;
		    if(fileFormat.equals("txt"))
		    {
		     TXTConv tx=new TXTConv();
		     text=tx.getFromText(url);
		    }
			else if(fileFormat.equals("pdf"))
			{
			 PDFConv pdf=new PDFConv();
			 text=pdf.getFromPDF(url);
			}
			else if(fileFormat.equals("doc"))
			{
			DOCConv doc=new DOCConv();
			 text=doc.getFromDOC(url);
			}
			else if(fileFormat.equals("jpg"))
			{
			 i=1;
			 System.out.println(url1);
			}
			else if(fileFormat.equals("png"))
			{
			  i=1;
			   System.out.println(url1);
			}
			if(i==0)
			{
		%>
		<textarea name="textarea" cols="80" rows="20" readonly="readonly" style="size:300"><%=text%></textarea>
		<%}
		else{ %>
		<div id="image" >
		<img src='<%=url1%>' alt="Image cannot be Displayed" width="" height=""/> 
		</div>
		<%} %></td>
		</tr></table>
		</form>
		</td></tr>
		<tr><td width="148">&nbsp;</td><td width="608">&nbsp;</td></tr>
		<tr><td colspan="2">&nbsp;</td></tr>
		</table>
		<div id="botcont"></div>
		</div>
		<div id="footer"><jsp:include page="footer.jsp"></jsp:include></div>
		<div style="clear:both;"></div>
		</div>
	</body>
</html>