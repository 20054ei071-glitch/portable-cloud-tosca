<%@ page import="java.io.*, java.text.SimpleDateFormat,java.text.DateFormat,java.sql.PreparedStatement,java.sql.Connection" %>
<jsp:directive.page import="db.CloudDB"/>
<jsp:useBean id="mybean" class="Common.GetData"></jsp:useBean>
<%
String contentType = request.getContentType();
System.out.println("Content type is :: " +contentType);
String loc1="";
if ((contentType != null) && (contentType.indexOf("multipart/form-data") >= 0)) 
{
DataInputStream in = new DataInputStream(request.getInputStream());
int formDataLength = request.getContentLength();

byte dataBytes[] = new byte[formDataLength];
int byteRead = 0;
int totalBytesRead = 0;
while (totalBytesRead < formDataLength) 
{
byteRead = in.read(dataBytes, totalBytesRead, formDataLength);
totalBytesRead += byteRead;
}
 
String file = new String(dataBytes);

String saveFile = file.substring(file.indexOf("filename=\"") + 10);

saveFile = saveFile.substring(0, saveFile.indexOf("\n"));

saveFile = saveFile.substring(saveFile.lastIndexOf("\\") + 1,saveFile.indexOf("\""));

System.out.println("fds");
//out.print(dataBytes);
String uploadfolder="\\Uploads";
loc1="/Uploads";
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
  loc1=loc1+"/"+orgfolder;
}
else
{
path=path+"\\admin";
loc1=loc1+"/admin";
}
if(teamfolder!=null)
{
  path=path+"\\"+teamfolder;
  loc1=loc1+"/"+teamfolder;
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
     
 String type=fileName.substring(fileName.lastIndexOf("."));
 String typeid=mybean.getTypeID(type);
  loc1=loc1+"/"+saveFile;
 saveFile=path+"\\"+saveFile;

 int lastIndex = contentType.lastIndexOf("=");
 String boundary = contentType.substring(lastIndex + 1,contentType.length());
  //out.println(boundary);
 int pos;
 pos = file.indexOf("filename=\"");

 pos = file.indexOf("\n", pos) + 1;

 pos = file.indexOf("\n", pos) + 1;

 pos = file.indexOf("\n", pos) + 1;

 int boundaryLocation = file.indexOf(boundary, pos) - 4;
 int startPos = ((file.substring(0, pos)).getBytes()).length;
 int endPos = ((file.substring(0, boundaryLocation)).getBytes()).length;

 FileOutputStream fileOut = new FileOutputStream(saveFile);
 //fileOut.write(dataBytes);
 fileOut.write(dataBytes, startPos, (endPos - startPos));
 fileOut.flush();
 fileOut.close();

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
 //pt.setString(5,location);
 pt.setString(5,loc1);
 pt.setString(6,datetime);
 pt.setString(7,typeid);
 pt.setString(8,fileview);
int i= pt.executeUpdate();
System.out.println(i);
con.close();
// cdb.insertQuery(sql);
 response.sendRedirect("UserHandler.jsp?errMsg=The File has been Uploaded successfully...");

}
%>