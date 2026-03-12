
<%@page import="db.CloudDB"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.io.File" %>
<%@page import="image.ConvertSpeed" %>
<%@page import="java.io.FileInputStream"%>
<%@page import="java.sql.PreparedStatement" %>
<%@page import="java.sql.Connection"%>
<%
    int i=0;
    String status=""; 
    String Admin_id="";
    String Emp_id="";
    String Admin="";
    String login_id="";
    String username="";
    String img="";
    img=request.getParameter("userImg");
    CloudDB db=new CloudDB();
    String key=request.getParameter("keyActivate");
    
    String sql_slt="SELECT * FROM `login_details` where activationkey='"+key+"'";
    
    ResultSet rs=db.selectQuery(sql_slt);
    FileInputStream fis;
    byte by[];
    if(rs.next())
    {
    	  	  i++;	
    	  	 login_id=rs.getString(1);
    		 username=rs.getString(3);
    }
    
    if(i==1)
    {
    	status="Active";
    	String sql_up="UPDATE login_details l SET status='"+status+"' where activationkey='"+key+"'";
    	db.updateQuery(sql_up);
        PreparedStatement ps;
        Connection con=db.getConnection();
    	ps=con.prepareStatement("update login_details set image=?  where activationkey='"+key+"'");
    		
    		System.out.println(" Image "+img);
    		String type=img.substring(img.indexOf(".")+1);
    		
    		 File f=new File(img);
	        
	        ConvertSpeed cs=new ConvertSpeed();
	        
	        File f1=cs.convertion(f,type);
	        System.out.println("f1"+f1.getName());
	        fis=new FileInputStream(f1);
	       
		     by= new byte[fis.available()+1];
		      fis.read(by);
		ps.setBytes(1,by);
		
		ps.executeUpdate();
		
    	session.setAttribute("u_name",username) ;
	    session.setAttribute("login_id",login_id);
        	  
 	    response.sendRedirect("index.jsp");
    	
    	
    }
    else
    {
    	session.invalidate();
    	response.sendRedirect("DuplicateKey.jsp");
    }
    
%>