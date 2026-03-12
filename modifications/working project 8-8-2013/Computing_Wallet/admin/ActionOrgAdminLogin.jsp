<%@page import="db.*" %>
<jsp:directive.page import="java.sql.ResultSet"/>
<%
   String Admin=null;
   String Admin_id=null;
   String Emp_id=null;
   String Admin_Status=null;
   
   int i=0;
   String admin_name=request.getParameter("adminuser");
   String admin_pwd=request.getParameter("adminpass");
   String admin_role=request.getParameter("key");
   String Status="";
 //  int ad_rol=Integer.parseInt(admin_role);
   
   System.out.println("The Role" +admin_role);
  out.println("Username and Password incorrect");
   

   
   String url="SELECT * FROM `login_details` where username='"+admin_name+"' and password='"+admin_pwd+"' and r_id='"+admin_role+"'";
   
   CloudDB process=new CloudDB();
   ResultSet rs_adm=process.selectQuery(url);
   
   if(rs_adm.next())
   {
	   Status=rs_adm.getString(6);
	   Admin_Status=rs_adm.getString(12);
	   
	   System.out.println("The Admin Status us"+Admin_Status);
	   
	   if(Status.equals("InActive"))
	   {
		   response.sendRedirect("CkeckMailActivation.jsp");
	   }
	   
	   else
	   { 
		    if(Admin_Status.equals("Blocked"))
		    {
		    	response.sendRedirect("AdminBlocked.jsp");
		    }
		    else
		    {
		    
	   i++;
	   Admin_id=rs_adm.getString(1);
	   System.out.println("The Admin_id"+Admin_id);
	   
	   Emp_id=rs_adm.getString(2);
	   
	   System.out.println("The Emp_id"+Emp_id);
	   
	   Admin=rs_adm.getString(3);
	   session.setAttribute("login_id",rs_adm.getString(1));
	   session.setAttribute("AdminName",Admin);
	   session.setAttribute("Admin_id",Admin_id);
	   session.setAttribute("Emp_id",Emp_id);
	   response.sendRedirect("OrgAdminHandler.jsp");
		    }
	   }
  		}
   %>
   <a href="/Computing_Wallet/admin/index.jsp">Click Here</a>