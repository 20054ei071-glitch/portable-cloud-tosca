<%
   String appl_process=request.getParameter("radiobutton");
    if(appl_process.equals("browse"))
    {
    	response.sendRedirect("BrowseFiles.jsp");
    }
    else if(appl_process.equals("create"))
    {
    	response.sendRedirect("CreateFile.jsp");
    }
    else if(appl_process.equals("upload"))
    {
    	response.sendRedirect("UploadFiles.jsp");
    }
%>