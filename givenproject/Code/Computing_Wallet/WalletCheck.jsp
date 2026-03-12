<jsp:directive.page import="db.CloudDB" />
<jsp:directive.page import="java.sql.ResultSet" />
<%@ page import="java.sql.*"%>
<%@page import="java.io.*"%>
<%@page import="db.CloudDB"%>
<%@page import="SQLBean.*"%>

<%
	String u_name = request.getParameter("userid");
	String u_pwd = request.getParameter("userpass");
	String role = request.getParameter("key");
	String status = "";
	int i = 0;

	String username = "";
	String login_id = "";

	CloudDB db = new CloudDB();
	String sql = "SELECT * FROM `wallet` where User_Pwd='"+ u_name + "' and  SecurePasswrd='" + u_pwd + "'" ;
			
	ResultSet rs_slt = db.selectQuery(sql);
	if(rs_slt.next())
	{
	  String url=rs_slt.getString(3);
	  String user=rs_slt.getString(1);
	  url=url+"&user="+user;
	  response.sendRedirect(url);
	
	}
	else
	{
	 response.sendRedirect("index.jsp");
	}
%>