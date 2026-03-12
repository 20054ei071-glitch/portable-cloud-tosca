<jsp:directive.page import="db.CloudDB"/>
<jsp:directive.page import="java.sql.ResultSet"/>

<%  
String u_name=request.getParameter("user");
  String u_pwd=request.getParameter("key");
  String role=request.getParameter("login");
  String status="";
  String login_id="";
  String username="";
  int i=0;
if(role.equals("true"))
{
  CloudDB db=new CloudDB();
  String sql="SELECT * FROM `login_details` where username='"+u_name+"' and  key1='"+u_pwd+"'";
  ResultSet rs_slt=db.selectQuery(sql);
 
  if(rs_slt.next())
  {
	  i++;
	  login_id=rs_slt.getString(1);
	  username=rs_slt.getString(3);
	  status=rs_slt.getString(6);
  }
  if(i>0)
  {
   session.setAttribute("u_name",username) ;
	    session.setAttribute("login_id",login_id);
	    response.sendRedirect("UserHandler.jsp");
  }
  }
%>