
<%@ page contentType="text/html; charset=iso-8859-1" language="java" import="java.sql.*" errorPage="" %>
<%@ page import="java.util.Date" %>
<%@ page import="java.io.*" %>
<%@page import="db.CloudDB"%>
<%
String req="";
  Blob img ;
    byte[] imgData = null ;
Connection con=null;
Statement st,st1=null;
ResultSet rs2,rs1=null;
CloudDB db=new CloudDB();
int did=Integer.parseInt(request.getParameter("name"));
System.out.println("Image Id==========================" +did);

con=db.getConnection();

st=con.createStatement();




try
{

req = "Select image From login_details Where emp_id="+did+"";

ResultSet rs3  = st.executeQuery ( req );

System.out.println(req);


if (rs3.next ())
{   
img = rs3.getBlob(1);

imgData = img.getBytes(1,(int)img.length());

response.setContentType("text/plain");
       OutputStream o = response.getOutputStream();
       o.write(imgData);
       o.flush();
       o.close();

}

    }
catch(Exception e)
{
	e.printStackTrace();
}
//video



  %>


