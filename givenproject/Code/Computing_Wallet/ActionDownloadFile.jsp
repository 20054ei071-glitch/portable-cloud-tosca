<%@ page import="java.io.*" %>
<jsp:useBean id="mybean" class="Common.GetData"></jsp:useBean>
<jsp:useBean id="filebean" class="fileConv.ProcessFile"></jsp:useBean>
<%

	String fileID=request.getParameter("flid");
	String toType=request.getParameter("radiobutton");
	
	mybean.doPost(request,response);
	mybean.getFileDetails(fileID);
	
		String flname	=mybean.fileName1;
		String fltype	=mybean.filetype1;
		String empID	=mybean.empID1;
		String empName	=mybean.empName1;
		String location	=mybean.location1;
	
	System.out.println(""+flname+" , "+fltype+" , "+empID+" , "+empName+" , "+location);
	
		String filein=application.getRealPath("")+location;
		String downLink=application.getRealPath("")+"\\Down\\";
		
		
File f=new File(downLink);
if(!f.exists())
{
f.mkdirs();
}


			flname=flname.substring(0,flname.indexOf("."));
			downLink=downLink+flname+"."+toType;
			fltype=fltype.substring(1);
			filebean.convertFile(filein,downLink,fltype,toType);
			downLink="Down/"+flname+"."+toType;
      
%><jsp:forward page="Download.jsp">
<jsp:param name="link" value="<%=downLink %>"/>
</jsp:forward>