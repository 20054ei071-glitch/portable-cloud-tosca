
<%@page import="java.io.*,java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1" />
<title>www.kjsoft.com</title>
	<SCRIPT type="text/javascript">
    window.history.forward();
    function noBack() { window.history.forward(); }
</SCRIPT>

<script type="text/JavaScript" src="script/script.js"></script>	
	<link rel="stylesheet" href="CSS/style.css" type="text/css" />
</head>

<body  onload="MM_preloadImages('image/menus.gif','image/menusf.gif','image/freea.gif','image/aboutb.gif')" 
onload="noBack();"
    onpageshow="if (event.persisted) noBack();" onunload="">
  <table width="100%" height="472" border="1" align="left">
    <tr>
       <td height="45" colspan="2" bgcolor="#666734"><jsp:include page="header.jsp"/></td>
    </tr>
    <tr>
       
       <td bgcolor="#FFFFFF" valign="top"><table width="830" height="109" border="1" align="left">
          <tr>
            <td height="31" colspan="16" bordercolor="#663300" bgcolor="#99BBB7" ><div align="center" class="style8 style63 style5">Organisation Activation Details </div></td>
          </tr>
          <tr>
            <td width="89" height="33" bordercolor="#663300" bgcolor="#99BBB7" ><div align="center"><span class="style11">Login_ID</span></div></td>
            <td width="112" bordercolor="#663300" bgcolor="#99BBB7"><div align="center" class="style64 style7"><strong> Emp_name</strong></div></td>
            <td width="104" bordercolor="#663300" bgcolor="#99BBB7" ><div align="center" class="style64 style7"><strong>Activation Key</strong></div></td>
             
            <td width="71" bordercolor="#663300" bgcolor="#99BBB7" ><div align="center" class="style64 style7"><strong>Resume</strong></div></td>
            
          
        </tr>
        <%
   // Class.forName("sun.jdbc.odbc.JdbcOdbcDriver");
     // Connection con=DriverManager.getConnection("jdbc:odbc:OnlineExam");
     
     Class.forName("com.mysql.jdbc.Driver");
	 String sqlcon="jdbc:mysql://localhost:3306/cloudcomputing";
	Connection con=DriverManager.getConnection(sqlcon,"root","root");
      try
              {
      Statement st=con.createStatement();
      ResultSet rs=st.executeQuery("select login_id,username,activationkey from login_details");
	  String  uid="",password="",activationkey="";
        while(rs.next())
            {
			uid=rs.getString("login_id");
			password=rs.getString("username");
			activationkey=rs.getString("activationkey");
			




      %>
        <tr>
          <td height="35" bordercolor="#663300" bgcolor="#99BBB7" ><div align="center"><%=uid%></div></td>
          <td bordercolor="#663300" bgcolor="#99BBB7" ><div align="center"><%=password%></div></td>
          <td bordercolor="#663300" bgcolor="#99BBB7" ><div align="center"><%=activationkey%></div></td>
         
          <td bordercolor="#663300" bgcolor="#99BBB7"><div align="center"><a href="/Computing_Wallet/EmpLoginActivation.jsp?key=<%=activationkey%>"><strong>Activate</strong></a></div></td>
        </tr>
        <%
      }
      }
      catch(Exception e)
              {
          out.println(e);
              }
            %>
      </table>
    </td>
  </tr>
      </table>
      	<div id="footer"> <jsp:include page="footer.jsp" /> </div>
</body>
</html>