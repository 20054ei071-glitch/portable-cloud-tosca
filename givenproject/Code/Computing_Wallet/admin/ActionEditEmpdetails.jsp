
<%@page import="db.CloudDB"%><%
  String EmpID=request.getParameter("EmpID");
  String EmpName=request.getParameter("empname");
  String Empdes=request.getParameter("empdesgn");
  String Emppermisiion=request.getParameter("permission");
  String EmpMail=request.getParameter("empmail");
  
  CloudDB db=new CloudDB();
  
  String sql_up="UPDATE emp_details e SET emp_name='"+EmpName+"',emp_desig='"+Empdes+"',p_id='"+Emppermisiion+"',emp_mail='"+EmpMail+"' where emp_id='"+EmpID+"'";
  
  
  
  db.updateQuery(sql_up);
  
  response.sendRedirect("ViewEmployees.jsp");
		  
  
  
%>