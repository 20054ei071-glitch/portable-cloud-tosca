<%@page import="db.*" %>
<jsp:directive.page import="java.sql.ResultSet"/>
<%
   String Admin=null;
   int i=0;
   String admin_name=request.getParameter("adminuser");
   String admin_pwd=request.getParameter("adminpass");
   String admin_role=request.getParameter("key");
 //  int ad_rol=Integer.parseInt(admin_role);
   System.out.println("Thr Role ID**************"+admin_role);
   String url="SELECT * FROM `login_details` where username='"+admin_name+"' and password='"+admin_pwd+"' and r_id='"+admin_role+"'" ;
   
   CloudDB process=new CloudDB();
   ResultSet rs_adm=process.selectQuery(url);
   
   if(rs_adm.next())
   {
	   i++;
	   Admin=rs_adm.getString(3);
	   session.setAttribute("AdminName",Admin);
	   session.setAttribute("login_id",rs_adm.getString(1));
	   response.sendRedirect("AdminHandler.jsp");
   }
   else
   {
	  session.invalidate();
	  response.sendRedirect("index.jsp");
    }
      
%>