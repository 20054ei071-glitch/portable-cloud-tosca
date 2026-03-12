<jsp:directive.page import="db.CloudDB"/>
<jsp:directive.page import="java.sql.ResultSet"/>
<%@page import="Common.MailSender"%>
<%@page import="java.util.UUID"%>
<%
String mailcontent="";
String mailblock="";
String org_id="";
String emp_id="";
String ActivationLink="";
String organ_name=request.getParameter("organizationname");
String organ_add=request.getParameter("address");
String organ_cont=request.getParameter("contact");
String organ_web=request.getParameter("website");
String organ_mail=request.getParameter("email");
String organ_adminname=request.getParameter("arganname");
String organ_uname=request.getParameter("organusername");
String organ_pwd=request.getParameter("orgLoginPwd");
String newid[]=new String[6];
String Activation="";
int i=0,j=0,k=0;
// Inserting Organization tab

String sql_ins1="INSERT INTO org_details (org_name,address,phone,org_website,org_mail,org_adminname) VALUES('"+organ_name+"','"+organ_add+"','"+organ_cont+"','"+organ_web+"','"+organ_mail+"','"+organ_adminname+"')";
CloudDB db=new CloudDB();
i=db.insertQuery(sql_ins1);

// Selecting The Organization table

String slt_ogr="SELECT * FROM `org_details` where org_name='"+organ_name+"'";
ResultSet rs_org=db.selectQuery(slt_ogr);

if(rs_org.next())
{
	org_id=rs_org.getString(1);
}

//Inserting Process org_emp table

String sql_ins2="INSERT INTO emp_details (org_id,emp_name,p_id)VALUES('"+org_id+"','"+organ_adminname+"','5')";
j=db.insertQuery(sql_ins2);

//selecting Process from Org table

String slt_emp_id="SELECT emp_id FROM `emp_details` where org_id='"+org_id+"' and p_id='5'";
ResultSet rs_emp_id=db.selectQuery(slt_emp_id);

if(rs_emp_id.next())
{
	emp_id=rs_emp_id.getString(1);
}

// Inserting in Login Table


       String id = UUID.randomUUID().toString();  
                        
       newid=id.split("-");
                  
       Activation=newid[4];

String sql_ins3="INSERT INTO login_details (emp_id,username,password,r_id,status,activationkey) VALUES('"+emp_id+"','"+organ_uname+"','"+organ_pwd+"','2','InActive','"+Activation+"')";
k=db.insertQuery(sql_ins3);
System.out.print("The Val is i"+i);
System.out.print("The Val is j"+j);
System.out.print("The Val is k"+k);

//Mailing Process



MailSender ms=new MailSender();

mailcontent="Organization Admin Login Details";
ActivationLink="http://localhost:8080/Computing/admin/OrgAdminLoginActivation.jsp?key="+Activation+"";
mailblock="Dear Organization Admin,\n\n We  have Created ID  successfully.\n\n Your Admin ID:"+organ_uname+" \n\n Password:"+organ_pwd+"\n\n \n Your Login Activation Link is:"+ActivationLink+"\n\n thank you, \n\n Regards, \n\n Cloud Computing Admin";

ms.mailing("","",organ_mail,mailcontent,mailblock);


if((i==1) && (j==1) && (k==1) )
{
	response.sendRedirect("AdminHandlerSucc.jsp");
}
else
{
	response.sendRedirect("AdminHandlerErr.jsp");
}
%>