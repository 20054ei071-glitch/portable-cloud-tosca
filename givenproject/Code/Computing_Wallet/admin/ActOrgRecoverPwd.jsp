
<%@page import="db.CloudDB"%>
<%@page import="java.util.UUID"%>
<%@page import="Common.MailSender"%>
<%@page import="java.sql.ResultSet"%>
<%
   CloudDB db=new CloudDB();
   int i=0;
   String admin_pwd="";
   String loginid="";
   String empid="";
   String status="";
   String mailcontent="";
   String ActivationLink="";
   String newid[]=new String[6];
   String Activation="";
   String mailblock="";
   String organ_uname="";
   String e_mail=request.getParameter("txtmail");
   
   String sql_chk="SELECT org_mail FROM `org_details`where org_mail='"+e_mail+"'";
   
  
   
   ResultSet rs_chk=db.selectQuery(sql_chk);
   
   if(rs_chk.next())
   {
	   System.out.println("The Sql is"+sql_chk);
	   i++;   
   }
   if(i==1)
   {  
	  String sql_slt="SELECT `cloudcomputing`.`login_details`.`password`, `cloudcomputing`.`login_details`.`login_id`,`cloudcomputing`.`login_details`.`username`,`cloudcomputing`.`emp_details`.`emp_id` FROM `cloudcomputing`.`org_details` JOIN `cloudcomputing`.`emp_details` ON `cloudcomputing`.`org_details`.`org_id` = `cloudcomputing`.`emp_details`.`org_id` JOIN `cloudcomputing`.`login_details` ON `cloudcomputing`.`emp_details`.`emp_id` = `cloudcomputing`.`login_details`.`emp_id` WHERE `cloudcomputing`.`org_details`.`org_mail` = '"+e_mail+"'";
	  ResultSet rs_slt=db.selectQuery(sql_slt);
	  
	  if(rs_slt.next())
	  {
		  admin_pwd=rs_slt.getString(1);
		  loginid=rs_slt.getString(2);
		  status=rs_slt.getString(4);
		  organ_uname=rs_slt.getString(3);
	  }
	  
	  String id = UUID.randomUUID().toString();  
      
      newid=id.split("-");
                 
      Activation=newid[4];
	  
	  
	  String sql_upt="UPDATE login_details l SET status='InActive',activationkey='"+Activation+"' where login_id='"+loginid+"'";
	  
	  
	  db.updateQuery(sql_upt);
	  
	  MailSender ms=new MailSender();

	  mailcontent="Organization Admin Login Details";
	  ActivationLink="http://localhost:8080/Computing/admin/OrgAdminLoginActivation.jsp?key="+Activation+"";
	  mailblock="Dear Organization Admin,\n\n Your Oragnization Password.\n\n Your Admin ID:"+organ_uname+" \n\n Password:"+admin_pwd+"\n\n \n Your Login Activation Link is:"+ActivationLink+"\n\n thank you, \n\n Regards, \n\n Cloud Computing Admin";

	  ms.mailing("","",e_mail,mailcontent,mailblock);
	  
	  
	  response.sendRedirect("SuccessRecoverPwd.jsp");
	
   }
   else
   {
%>
<jsp:forward page="ForgetPassword.jsp">
  <jsp:param value="InValid Email Address" name="msg"/>
</jsp:forward>
<%
   }
%>
