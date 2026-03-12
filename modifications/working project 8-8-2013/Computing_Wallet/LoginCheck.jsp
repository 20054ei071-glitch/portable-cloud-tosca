<jsp:directive.page import="db.CloudDB" />
<jsp:directive.page import="java.sql.ResultSet" />
<%@ page import="java.sql.*"  %>
<%@page import="java.io.*" %>
<%@page import="db.CloudDB" %>
<%@page import="SQLBean.*" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
	<head>
		<meta http-equiv="Content-Type"
			content="text/html; charset=iso-8859-1" />
		
		<link rel="stylesheet" href="CSS/style.css" type="text/css" />
		<SCRIPT type="text/javascript">
    window.history.forward();
    function noBack() { window.history.forward(); }
</SCRIPT>
	</head>

	<body onload="noBack();" onpageshow="if (event.persisted) noBack();" onunload="">
		<div id="fullpage">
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
 System.out.println("login check   :"+u_name+"  :"+u_pwd+" :"+role );
  if(rs_slt.next())
  {
	  i++;
	  login_id=rs_slt.getString(1);
	  username=rs_slt.getString(3);
	  status=rs_slt.getString(6);
	   System.out.println("login check   :"+u_name);
  }
  if(i>0)
  {
	  if(status.equals("InActive"))
	  {
		  response.sendRedirect("ActivateMail.jsp");
		  
	  }
	  else
	  {  
	   
	   System.out.println("login check   :"+u_name);
	  } 	  
	   System.out.println("login check   :"+u_name);
%>
			<%!
    String keyid1="";
 %>
			<%
		
			int size = 0;
			InputStream sImage;
			byte[] bytearray = new byte[1000];
			keyid1 =UID.getUnique_ID();
			sql="update login_details set key2='"+keyid1+"' where username='"+u_name+"'";
			System.out.println(sql);
			db.insertQuery(sql);
			sql="update wallet set User_Pwd='"+keyid1+"' where Username='"+u_name+"'";
			System.out.println(sql);
			db.insertQuery(sql);
			 System.out.println("login check   :"+u_name);
			if (keyid1 == null) {
			 System.out.println("login check   :"+u_name);
				RequestDispatcher dis = request
						.getRequestDispatcher("Login_error.jsp");
				dis.forward(request, response);
			} System.out.println("login check   :"+u_name);
			Connection con = db.getConnection();
			Statement st = con.createStatement();
			sql="SELECT emp_id FROM `login_details`where username='"+u_name+"'";
			System.out.println(sql);
			ResultSet rs = st.executeQuery(sql);
			
			
			if (rs.next()) {

				//session.setAttribute("user", request.getParameter("username"));

				System.out.println("Inside Login_verify        "+rs.getString(1));
		%>
			<TABLE height="100%" BORDER=0 align="center" CELLPADDING=0
				CELLSPACING=0>
				<TR>
					<TD width="473" valign="top"
						style="border: #009191 1px solid; margin: 20px 15px 0px 10px">
						<br />
						<br />
						<p align="center">
							
						</p>
						<p align="center" class="style6">
							<%
							}
							System.out.println("After while");
						%>
							Verify Your Image !
						</p>
						<p align="center"><img src="ImageViewProcess.jsp?name=<%=rs.getString(1) %>" alt="Image" width="107" height="101" /></p>
												<p align="center" class="style6">
							Your Secure Key is...

							<input name="key" type="text"  readonly="readonly" value="<%=keyid1%>">
						</p>
						<h1 align="right">
							<a href="Wallet.jsp">Go to my wallet...</a>
						</h1>
						<p></p>
					</TD>
				</TR>
				
				</TR>
			</TABLE>
			
		</div>
	</body>
</html>
<%
			}
  
    if(i<=0)
    {
    	response.sendRedirect("index.jsp");
    }
 
           %>
           
           