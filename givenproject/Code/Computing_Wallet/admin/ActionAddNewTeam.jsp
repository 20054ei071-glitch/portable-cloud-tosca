<%@page import="java.sql.*"%>
<%@page import="db.CloudDB"%><%
  ResultSet rs_slt=null;
  String orgid="";
  String TeamName=request.getParameter("teamname");
  String TeamDes=request.getParameter("teamdes");
  
  String id=(String)session.getAttribute("Emp_id");
  
  System.out.println("The ID is111111111111111111"+id);
  
  String sql_slt="SELECT org_id FROM `emp_details`where emp_id='"+id+"'";
  
  CloudDB db=new CloudDB();
  
  rs_slt=db.selectQuery(sql_slt);
  
  if(rs_slt.next())
  {
    orgid=rs_slt.getString(1);
  }
  
  
  String sql_ins="INSERT INTO team_details (org_id,team_name,description) VALUES('"+orgid+"','"+TeamName+"','"+TeamDes+"')";
  
  db.insertQuery(sql_ins);
  
  response.sendRedirect("OrgAdminHandler.jsp");
%>