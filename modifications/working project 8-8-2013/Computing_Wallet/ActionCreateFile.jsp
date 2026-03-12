<jsp:useBean id="mybean" class="Common.GetData"></jsp:useBean>
<jsp:useBean id="filebean" class="fileConv.ProcessFile"></jsp:useBean>
<%@ page import="java.io.*, java.text.SimpleDateFormat,java.text.DateFormat,java.sql.PreparedStatement,java.sql.Connection" %>
<jsp:directive.page import="db.CloudDB"/>
<%

String toType=request.getParameter("radiobutton");
String saveFile=request.getParameter("filename");
System.out.println(saveFile);
saveFile=saveFile+"."+toType;
String text=request.getParameter("textarea");

String uploadfolder="\\Uploads";
String orgfolder;
String teamfolder;
String path;

path=application.getRealPath("")+uploadfolder;

mybean.doPost(request,response);

orgfolder=mybean.getOrgName();

teamfolder=mybean.getTeamName();

if(orgfolder!=null)
{
  path=path+"\\"+orgfolder;
}
else
{
path=path+"\\admin";
}
if(teamfolder!=null)
{
  path=path+"\\"+teamfolder;
}

File f=new File(path);
if(!f.exists())
{
f.mkdirs();
}

String empid=mybean.getEmpID();
String orgid=mybean.getOrgID();
String teamid=mybean.getTeamID();
String fileName=saveFile;

 DateFormat dateFormat = new SimpleDateFormat("yyyy/MM/dd HH:mm:ss");
 java.util.Date sdate = new java.util.Date();
 String datetime = dateFormat.format(sdate); 
     System.out.println(" here1 "+saveFile+" * "+fileName );
 String type=fileName.substring(fileName.lastIndexOf("."));
 System.out.println(type);
 String typeid=mybean.getTypeID(type);
 saveFile=path+"\\"+saveFile;
 try{
   if(toType.equals("doc"))
   {
 	filebean.saveDOC(text,saveFile);
 	}
   else if(toType.equals("txt"))
   {
	filebean.saveTXT(text,saveFile);
	}
   else if((toType.equals("pdf")))
   {
	filebean.savePDF(text,saveFile);
	}
 }
 catch(Exception e)
 {
	 e.printStackTrace();
 }
 String location=saveFile.substring(path.indexOf(uploadfolder));

 String sql="insert into `file_details` ( emp_id, org_id, team_id, file_name,"+
					 "location, date_upload, file_tid,fileview) values(?,?,?,?,?,?,?,?)";
String fileview="view";
 System.out.println(sql);
 CloudDB cdb=new CloudDB();
 Connection con= cdb.getConnection();
 PreparedStatement pt=con.prepareStatement(sql);
 pt.setString(1,empid);				
 pt.setString(2,orgid);
 pt.setString(3,teamid);
 pt.setString(4,fileName);
 pt.setString(5,location);
 pt.setString(6,datetime);
 pt.setString(7,typeid);
 pt.setString(8,fileview);
int i= pt.executeUpdate();
System.out.println(i);
con.close();
// cdb.insertQuery(sql);
 response.sendRedirect("UserHandler.jsp?errMsg=The File has been Saved successfully...");

%>