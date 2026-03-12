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
   function validate()
     {
	 if(!(document.createfile.radiobutton[0].checked) 
	 && !(document.createfile.radiobutton[1].checked) && !(document.createfile.radiobutton[2].checked))
		  {
		     alert("Pick Any File Format You wise To Create");
			  return false;
		  }
	 if(document.createfile.filename.value=="")
	 {
	  alert("Enter Filename to save");
	   return false;
	 }
	 if(document.createfile.textarea.value=="")
	 {
	  alert("Enter text to save");
	   return false;
	 }
	 return true;
	 }
</script>
	</head>
	<%
	if (session.getAttribute("login_id") == null || session.getAttribute("login_id") == "") {
			response.sendRedirect("index.jsp");
		}
	
	%>
<body onload="MM_preloadImages('image/menus.gif','image/menusf.gif','image/freea.gif','image/aboutb.gif')" 
onload="noBack();"
    onpageshow="if (event.persisted) noBack();" onunload="">
		<div id="fullpage">
			<div id="header"><jsp:include page="header.jsp"></jsp:include></div>
			<div id="midtop">
				<div id="midtopee">
				<div id="blink">
						<a href="UserHandler.jsp" >Home</a>
						<a href="BrowseFiles.jsp" >Browse Files</a>
						<a href="CreateFile.jsp" class="current">Create File</a>
						<a href="UploadFiles.jsp" >Upload File</a></div>
				</div>
			</div>
			<div id="midcont">
			<table>
			<tr><td width="352">&nbsp;</td>
				<td width="412" align="right">&nbsp;</td>
			</tr>
			<tr>
		<td valign="top" colspan="2">
		<form method="post" name="createfile" action="ActionCreateFile.jsp" onsubmit="return validate();">
		<table width="100%">
		<tr><td>&nbsp;</td><td>&nbsp;&nbsp;&nbsp;&nbsp;Save as file type:</td><td>&nbsp;</td></tr>
		<tr><td>&nbsp;</td><td align="center"  width="365">	
		<table border="0" width="100%" height="31">

          <tr>
            <td align="center"><label>
             
                <input name="radiobutton" type="radio" value="doc" />
                .doc
            </label></td>
            <td align="center"><label>
                <input name="radiobutton" type="radio" value="pdf" />
                .pdf
            </label></td>
			<td align="center"><label>
			    <input name="radiobutton" type="radio" value="txt" />
			    .txt
			</label></td>
          </tr>
        </table></td>
        <td>&nbsp;</td></tr>
        <tr><td>&nbsp;</td><td>&nbsp;&nbsp;&nbsp;&nbsp;File Name:</td><td>&nbsp;</td></tr>
        <tr><td>&nbsp;</td><td  width="365"><input type="text" name="filename" id="filename"/> </td><td>&nbsp;</td></tr>
		<tr><td>&nbsp;</td>
		<td align="center">
			<textarea name="textarea" id="textarea" cols="80" rows="20" style="size:300"></textarea></td>
		<td>&nbsp;</td>
		</tr>
		<tr><td>&nbsp;</td><td align="right">  <input type="submit" name="Submit" value="Create" /></td><td>&nbsp;</td></tr></table>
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