<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1" />
<script type="text/JavaScript" src="script/script.js"></script>
<link rel="stylesheet" href="CSS/style.css" type="text/css" />

<script language="javascript">
   function validate()
     {
	 if(!(document.SelectApp.radiobutton[0].checked) 
	 && !(document.SelectApp.radiobutton[1].checked) && !(document.SelectApp.radiobutton[2].checked))
		  {
		     alert("Pick Any Application You wise To Process");
			  return false;
		  }
		return true;
	 }
</script>
</head>
<%
if(session.getAttribute("login_id")==null ||session.getAttribute("login_id")=="" )
{
   response.sendRedirect("index.jsp");
  }
%> 
<body onload="MM_preloadImages('image/menus.gif','image/menusf.gif','image/freea.gif','image/aboutb.gif')">
<div id="fullpage">
          <div id="header"><jsp:include page="header.jsp" ></jsp:include></div>
            
  <div id="midtop">
		      <div id="midtopee">
			    <div id="blink">
				  <a href="UserHandler.jsp" class="current">Home</a>
				  <a href="BrowseFiles.jsp" >Browse Files</a>
				  <a href="CreateFile.jsp" >Create File</a>
				  <a href="CommonSearch.jsp" >Common Search </a></div>
			    </div>
			  </div>
																      
			<div id="midcont">
			  <table>
			    <tr>
				  <td>&nbsp;</td>
			      <td width="352">&nbsp;</td>
		          <td width="412" align="right">&nbsp;</td>
				  <td>&nbsp;</td>
			    </tr>
			    <tr><td>&nbsp;</td>
			      <td colspan="2">
			       <form name="SelectApp" method="post" action="ActionAppSelect.jsp" onsubmit="return validate();">
			        <table align="center">
					<tr><td colspan="2">&nbsp;</td></tr>
				     <tr>
				     <td colspan="2" align="center" class="topcon"><strong>Welcome To Cloud Computing File </strong></td>		
		             </tr>
					 <tr> <td colspan="2">&nbsp;</td> </tr>
					 <tr><td colspan="2">
					  <table>
			          <tr>
             	 		 <td height="25" colspan="2" class="topcon">
             	 		 <%if(request.getParameter("errMsg")!=null){ %>
             	 	 	 <div align="center" id="ErrMsg" style="color:#F0382F"><%=request.getParameter("errMsg") %></div>
             	 	 	 <%}else
             	 	 	 { %>
             	 	 	 <div align="center" id="ErrMsg" style="color:#F0382F"></div>
             	 	 	 <%} %>
             	 	 	 </td>
                      </tr>
                	  </table></td></tr>
			         <tr>
			          <td colspan="2" align="center" class="topcon"><strong>Select The Application You Need To Process </strong></td>
		             </tr>
					 <tr><td colspan="2">&nbsp;</td></tr> 
			         <tr>
			          <td align="right"><input name="radiobutton" type="radio" value="browse" />&nbsp;</td>
			          <td>&nbsp;<label>Browse The File </label></td>
			         </tr>
			         <tr>
			          <td align="right"><input name="radiobutton" type="radio" value="create" />&nbsp;</td>
			          <td>&nbsp;Create The File </td>
			         </tr>
			         <tr>
			          <td align="right"><input name="radiobutton" type="radio" value="upload" />&nbsp;</td>
			          <td>&nbsp;Upload/Share The File </td>
			         </tr>
			         <tr>
			          <td width="148">&nbsp;</td>
		              <td width="378"><label><input type="submit" name="Submit" value="Process" /></label></td>
			         </tr>
			         <tr><td colspan="2">&nbsp;</td></tr>
			      </table>
			      </form></td>
		        </tr>
			    <tr><td>&nbsp;</td>  <td colspan="2">&nbsp;</td></tr>
			  </table>
			   <div id="botcont"></div>
  </div>
			<div id="footer">  <jsp:include page="footer.jsp" ></jsp:include>	</div>
		    <div style="clear:both;"></div>
</div>
</body>
</html>