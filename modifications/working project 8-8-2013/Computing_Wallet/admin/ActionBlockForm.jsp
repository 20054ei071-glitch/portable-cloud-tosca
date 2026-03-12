
<%@page import="db.CloudDB"%><%
   String process=request.getParameter("blockstatus");
   String E_id=request.getParameter("Id");
   CloudDB db=new CloudDB();
   
   String sql="UPDATE login_details  SET adminstatus='"+process+"' where emp_id='"+E_id+"'";
   db.updateQuery(sql);
   
   response.sendRedirect("AdminHandlerSucc.jsp");
   
   
%>