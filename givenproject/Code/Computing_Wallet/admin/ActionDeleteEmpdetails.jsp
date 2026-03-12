
<%@page import="db.CloudDB"%><%
CloudDB db=new CloudDB();
String EmpID=request.getParameter("EmpID");

String sql_del1="DELETE FROM emp_details WHERE emp_id='"+EmpID+"'";

db.updateQuery(sql_del1);

String sql_del2="DELETE FROM login_details 	WHERE emp_id='"+EmpID+"'";

db.updateQuery(sql_del2);


response.sendRedirect("ViewEmployees.jsp");


%>