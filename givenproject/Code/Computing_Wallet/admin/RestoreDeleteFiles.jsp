
<%@page import="db.CloudDB"%>
<%
   CloudDB db=new CloudDB();
    
   String file_id=request.getParameter("fileid");
   
   String sql_chng="UPDATE file_details f SET fileview='view' where f_id='"+file_id+"'";
   
   db.updateQuery(sql_chng);
   
   response.sendRedirect("OrgAdminHandler.jsp");
   
  
%>