<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1" />
<link rel="stylesheet" href="CSS/style.css" type="text/css" />
    	<SCRIPT type="text/javascript">
    window.history.forward();
    function noBack() { window.history.forward(); }
</SCRIPT>
    
    
    <script src="http://www.google.com/jsapi?key=ABQIAAAAdbEYnQ3mG0ZEZUAhcHv2JhQwEj8iZXjnIKl_VFZKUd6-JfP5jRRH31de10f1_fC7u5jJvKAYvfxwLQ" type="text/javascript"></script>
    <script language="Javascript" type="text/javascript">
    //<![CDATA[

    google.load("search", "1");

    function OnLoad() {
      // Create a search control
      var searchControl = new google.search.SearchControl();

      // Add in a full set of searchers
      var localSearch = new google.search.LocalSearch();
      searchControl.addSearcher(localSearch);
      searchControl.addSearcher(new google.search.WebSearch());
      searchControl.addSearcher(new google.search.VideoSearch());
      searchControl.addSearcher(new google.search.BlogSearch());

      // Set the Local Search center point
      localSearch.setCenterPoint("New York, NY");

      // Tell the searcher to draw itself and tell it where to attach
      searchControl.draw(document.getElementById("searchcontrol"));

      // Execute an inital search
      searchControl.execute("CloudComputing");
    }
    google.setOnLoadCallback(OnLoad);

    //]]>
    </script>
</head>
<%
if(session.getAttribute("login_id")==null ||session.getAttribute("login_id")=="" )
{
   response.sendRedirect("index.jsp");
  }
%> 
<body onload="MM_preloadImages('image/menus.gif','image/menusf.gif','image/freea.gif','image/aboutb.gif')" 
onload="noBack();"
    onpageshow="if (event.persisted) noBack();" onunload="">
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
					<tr><td width="526">&nbsp;</td></tr>
				     <tr>
				     <td align="center" class="topcon"><strong>Welcome To Cloud Computing Searching </strong></td>		
		             </tr>
					 <tr> <td>&nbsp;</td> </tr>
					 <tr><td><div id="searchcontrol">Loading...</div></td>
					 </tr>
			         <tr>
			          <td class="topcon">&nbsp;</td>
		             </tr>
					 <tr><td>&nbsp;</td></tr>
			         <tr><td>&nbsp;</td></tr>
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