<jsp:directive.page import="db.CloudDB"/>
<jsp:directive.page import="java.sql.ResultSet"/>
<%@page import="Common.MailSender"%>
<%@page import="SQLBean.UID"%>
<%@page import="java.util.UUID" %>
<%
  String emp_name=request.getParameter("empname");
  String emp_desg=request.getParameter("empdesgn");
  String emp_team=request.getParameter("team");
  String emp_perm=request.getParameter("permission");
  String emp_logid=request.getParameter("emploginid");
  String emp_logpwd=request.getParameter("emploginpwd");
  String emp_mail=request.getParameter("empmail");
  String admin_id=(String)session.getAttribute("Admin_id");
  String secure=request.getParameter("empsecurepwd");
  String org_id="";
  String emp_id="";
  String mailcontent="";
  String mailblock="";
  String ActivationLink="";
  String Activation="";
  String newid[]=new String[6];
  String key= UID.getUnique_ID();
  String key1=UID.getUnique_ID1();
  int i=0, j=0;
  // Selecting org id
  
  CloudDB db=new CloudDB();
  String sql_slt="SELECT org_id FROM `emp_details`where emp_id='"+(String)session.getAttribute("Emp_id")+"'";
  ResultSet rs_slt=db.selectQuery(sql_slt);
  if(rs_slt.next())
  {
	  org_id=rs_slt.getString(1) ;
  }
  
  //Insert into Emp Details
  
  String sql_ins="INSERT INTO emp_details (org_id,emp_name,team_id,emp_desig,p_id,emp_logid,emp_mail) VALUES('"+org_id+"','"+emp_name+"','"+emp_team+"','"+emp_desg+"','"+emp_perm+"','"+emp_logid+"','"+emp_mail+"')";
  i=db.insertQuery(sql_ins);
  
  //Selecting Emp_id
  
  String sql_sltempid="SELECT emp_id FROM `emp_details` where emp_logid='"+emp_logid+"'";
  ResultSet rs_empid=db.selectQuery(sql_sltempid);
  
  if(rs_empid.next())
  {
	  emp_id = rs_empid.getString(1);
  }
  
  //Inserting into Login Table
  
  
       String id = UUID.randomUUID().toString();  
                        
       newid=id.split("-");
                  
       Activation=newid[4];
  
  String sql_inslog="INSERT INTO login_details (emp_id,username,password,r_id,status,activationkey,secure_pwd,key1,key2) VALUES('"+emp_id+"','"+emp_logid+"','"+emp_logpwd+"','3','InActive','"+Activation+"','"+secure+"','"+key+"','"+key1+"')";
  System.out.println("The query is"+sql_inslog);
  j=db.insertQuery(sql_inslog);
  int k;
  if(j>0)
  {
	  String url="ValidateWallet.jsp?login=true&key="+key;
    String sql_in="insert into wallet(Username, SecurePasswrd, url, User_Pwd) values('"+emp_logid+"','"+secure+"','"+url+"','"+key1+"')";
    
    
    k=db.insertQuery(sql_in);
  }
  System.out.println("The query is"+sql_inslog);
  System.out.println("The Value of j is"+j);
  
  if((i>0)&&(j>0))
  {
	  MailSender ms=new MailSender();
	  mailcontent="Employee Login Details";
	  ActivationLink="http://localhost:8080/Computing/EmpLoginActivation.jsp?key="+Activation+"";
	  mailblock="Dear Organization Employee,\n\n We  have Created ID  successfully.\n\n Your Employee ID:"+emp_logid+" \n\n Password:"+emp_logpwd+"\n\n \n Your Login Activation Link is:"+ActivationLink+"\n\n thank you, \n\n Regards, \n\n Cloud Computing Admin";

	  ms.mailing("","",emp_mail,mailcontent,mailblock);
	  
	  response.sendRedirect("EmpCreatedSuccessfully.jsp");
  }
  else
  {
	  response.sendRedirect("OrgAdminErrMsg.jsp");
  }
  
%>