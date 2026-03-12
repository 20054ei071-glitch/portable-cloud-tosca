<%@page import="db.CloudDB"%>
<%@page import="java.sql.ResultSet"%><div id="definition">
<%
   String emp_id=request.getParameter("emp_id");
%>
<jsp:useBean id="mybean" class="Common.GetData"></jsp:useBean>
<%
  String e_name="";
  String e_des="";
  String e_team="";
  String e_rghtslevel="";
  String e_email="";
  
  mybean.doPost(request,response);
  
  String sql_slt="SELECT * FROM `emp_details` where emp_id='"+emp_id+"'";
  
  CloudDB db=new CloudDB();
  
  ResultSet rs_slt=db.selectQuery(sql_slt);
  
  while(rs_slt.next())
  {
	  e_name=rs_slt.getString(4);
	  e_des=rs_slt.getString(5);
	  e_team=rs_slt.getString(3);
	  e_rghtslevel=rs_slt.getString(6);
	  e_email=rs_slt.getString(8);
  }
  
%>

<html >
<head>
</head>
<body>
<table width="525" cellpadding="2" cellspacing="2">
						  <tr>
					        <td colspan="3" align="center" class="topcon">Add New Employee </td>
					      </tr>
						  <tr><td colspan="3">&nbsp;</td></tr>
					      <tr>
					        <td width="146" align="right" class="topcon">Employee Name </td>
					        <td width="6" align="center" class="topcon"><strong>:</strong></td>
					        <td width="351" align="left" class="topcon"><%=e_name%></td>
					      </tr>
					      <tr>
					        <td align="right" class="topcon">Employee Desgination</td>
					        <td align="center" class="topcon"><strong>:</strong></td>
					        <td align="left" class="topcon"><%=e_des%></td>
					      </tr>
					      <tr>
					        <td align="right" class="topcon">Select The Team </td>
					        <td align="center" class="topcon"><strong>:</strong></td>
					        <td align="left" class="topcon"><%=e_team%></td>
					      </tr>
					      <tr>
					        <td align="right" class="topcon">Select The Rights Level </td>
					        <td align="center" class="topcon"><strong>:</strong></td>
					        <td align="left" class="topcon"><%=e_rghtslevel%></td>
  						  </tr>
					      <tr>
					        <td align="right" class="topcon">Employee Email </td>
					        <td align="left" class="topcon">&nbsp;</td>
					        <td align="left" class="topcon"><%=e_email%></td>
  						  </tr>
					      <tr>
					        <td align="left" class="topcon">&nbsp;</td>
					        <td align="left" class="topcon">&nbsp;</td>
					        <td align="left" class="topcon"><label></label></td>
					      </tr></table>
<p><a href="#" class="lbAction" rel="deactivate">Back</a></p>
</body>
</html>
</div>