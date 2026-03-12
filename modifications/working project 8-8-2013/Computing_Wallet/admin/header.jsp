<title>Cloud Computing</title>
<link rel="stylesheet" href="CSS/style.css" type="text/css" />
<div id="tophead" align="center">
		<div id="logos"></div>
		    <div id="littlemenu">
	<%
   String Admin_Name=(String)session.getAttribute("AdminName");
 if(Admin_Name!=null)
   {
%> 
	 <div id="greeting"  >    Welcome  <%=Admin_Name%>  &nbsp;| &nbsp; <a href="AdminLogout.jsp" style="text-decoration:none;color:#009999">Logout</a></div>  
	<%}
	 %>
	        </div>
</div>
