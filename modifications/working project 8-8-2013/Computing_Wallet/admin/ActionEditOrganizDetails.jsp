
<%@page import="db.CloudDB"%><%
 String o_id=request.getParameter("org_id");
 String o_name=request.getParameter("orgname");
 String o_address=request.getParameter("org_add");
 String o_number=request.getParameter("organcontnum");
 String o_web=request.getParameter("organ_website");
 String o_mail=request.getParameter("organ_mail");
 String o_adminanm=request.getParameter("org_adminname");
 
 CloudDB db=new CloudDB();
 
 String sql_upd="UPDATE org_details SET org_name='"+o_name+"',address='"+o_address+"',phone='"+o_number+"',org_website='"+o_web+"',org_mail='"+o_mail+"',org_adminname='"+o_adminanm+"' where org_id='"+o_id+"'";
 
 db.updateQuery(sql_upd);
 
 
 response.sendRedirect("ViewOrganization.jsp");
 
 
%>