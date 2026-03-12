<jsp:directive.page import="db.CloudDB"/>
<jsp:directive.page import="java.sql.ResultSet"/>
<%
 
  String u_name=request.getParameter("userid");
  String u_pwd=request.getParameter("userpass");
  String role=request.getParameter("key");
  String status="";
  int i=0;
  String username="";
  String login_id="";
  CloudDB db=new CloudDB();
  String sql="SELECT * FROM `login_details` where username='"+u_name+"' and  password='"+u_pwd+"' and r_id='"+role+"'";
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
	  if(status.equals("InActive"))
	  {
		  response.sendRedirect("ActivateMail.jsp");
	  }
	  else
	  {  
	    session.setAttribute("u_name",username) ;
	    session.setAttribute("login_id",login_id);
	    response.sendRedirect("LoginCheck.jsp");
	  } 
	  
	  
	  
	  
  }	  
  else
  {
	  response.sendRedirect("index.jsp");
  }
%>