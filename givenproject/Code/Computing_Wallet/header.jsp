<title>Cloud Computing</title>
<link rel="stylesheet" href="CSS/style.css" type="text/css" />
<div id="tophead" align="center">
		<div id="logos"></div>
		    <div id="littlemenu">
			
	<%
   String User_Name=(String)session.getAttribute("u_name");
   if(User_Name!=null)
   {
%> 

	<div id="greeting"  >    Welcome <%=User_Name%>  &nbsp;| &nbsp;  <a href="Logout.jsp" style="text-decoration:none;color:#009999">Logout</a></div>
	<%}
	 %>
				     
	        </div>
</div>
