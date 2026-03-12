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
	    if(document.uploadfile.uploadfile.value=="")
		{
			
		  alert("Browse The File to upload");
		  return false;
		 }
	    else
	    {
	    	  var valid_extensions = /(.doc|.pdf|.txt|.jpg|.png|.gif)$/i;  
	  	    
	  	     
	  	        if(document.uploadfile.uploadfile.value) 
		  	        {  
	  	            if (valid_extensions.test(document.uploadfile.uploadfile.value))
		  	        {  
	  	                return true;  
	  	            } 
	  	            else 
		  	            {  
                           alert("Invalid File");
                           document.uploadfile.uploadfile.value="";   
	  	                   return false;  
	  	               }  
	  	            } 
	  	        
	  	     
	  		      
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
	<body onload="MM_preloadImages('image/menus.gif','image/menusf.gif','image/freea.gif','image/aboutb.gif')" onload="noBack();"
    onpageshow="if (event.persisted) noBack();" onunload="">
		<div id="fullpage">
			<div id="header"><jsp:include page="header.jsp"></jsp:include></div>
			<div id="midtop">
				<div id="midtopee">
					<div id="blink">
						<a href="UserHandler.jsp" >Home</a>
						<a href="BrowseFiles.jsp" >Browse Files</a>
						<a href="CreateFile.jsp" >Create File</a>
						<a href="UploadFiles.jsp" class="current">Upload File</a></div>
				</div>
			</div>

			<div id="midcont">
				<table>
					<tr>
						<td width="352">&nbsp;</td>
						<td width="412" align="right">&nbsp;</td>
					</tr>
					<tr>
						<td colspan="3">
							<table align="center">
								<tr><td colspan="3">&nbsp;</td></tr>
								<tr>
									<td colspan="3" align="center" class="topcon">
										Welcome To Upload and Share the File </td>
								</tr>
								<tr> <td colspan="3">&nbsp;</td> </tr>
								<tr>
								 <td>&nbsp;</td>
									<td valign="top">
										<form method="post" name="uploadfile"
											action="ActionUploadFile.jsp" enctype="multipart/form-data" onsubmit="return validate()"	>
											<table>
												<tr>
													<td colspan="2" align="center" class="topcon"><strong>
													  Upload Files </strong></td>
												</tr>
												<tr><td colspan="2">&nbsp;</td></tr>
												<tr>
												  <td height="27" colspan="2" align="center">Upload files of type *.doc,*.txt,*.pdf,*.jpg,*.png</td>
												</tr>
												<tr><td colspan="2">&nbsp;</td></tr>
												<tr>
													<td align="right">Browse The File</td>
												  <td>
													  <label></label>
										 <input name="uploadfile" type="file" id="uploadfile"  /></td>
												</tr>
												<tr><td>&nbsp;</td><td>&nbsp;</td></tr>
												<tr>
													<td width="177">&nbsp;</td>
													<td width="358">
														<label>
															<input type="submit" name="Submit" value="Upload" />
														</label>													</td>
												</tr>
												<tr><td colspan="2">&nbsp;</td></tr>
											</table>
										</form>
									</td>
									 <td>&nbsp;</td>
								</tr>
								<tr>
									<td colspan="3" >&nbsp;</td>
									
								</tr>
								<tr><td colspan="3">&nbsp;</td></tr>
							</table>
						</td>
					</tr>
					<tr><td colspan="2">&nbsp;</td></tr>
				</table>
				<div id="botcont"></div>
			</div>
			<div id="footer"><jsp:include page="footer.jsp"></jsp:include></div>
			<div style="clear:both;"></div>
		</div>
	</body>
</html>