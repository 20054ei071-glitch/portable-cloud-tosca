
<%@page import="db.CloudDB"%>
<%@page import="java.sql.ResultSet"%>
<%
    int i=0;
    String status=""; 
    String Admin_id="";
    String Emp_id="";
    String Admin="";
    String Adminstat="";
    CloudDB db=new CloudDB();
    String key=request.getParameter("keyActivate");
    
    String sql_slt="SELECT * FROM `login_details` where activationkey='"+key+"'";
    
    ResultSet rs=db.selectQuery(sql_slt);
    
    if(rs.next())
    {
    	Admin_id=rs.getString(1);
    	Emp_id=rs.getString(2);
   	    Admin=rs.getString(3);
   	    session.setAttribute("login_id",rs.getString(1));
    	i++;	
    }
    
    if(i==1)
    {
    	status="Active";
    	Adminstat="Access";
    	String sql_up="UPDATE login_details l SET status='"+status+"',adminstatus='"+Adminstat+"' where activationkey='"+key+"'";
    	db.updateQuery(sql_up);
    	
        	  
 	  
 	   session.setAttribute("AdminName",Admin);
 	   session.setAttribute("Admin_id",Admin_id);
 	   session.setAttribute("Emp_id",Emp_id);
 	   response.sendRedirect("OrgAdminHandler.jsp");
    	
    	
    }
    else
    {
    	session.invalidate();
    	response.sendRedirect("DuplicateKey.jsp");
    }
    
%>