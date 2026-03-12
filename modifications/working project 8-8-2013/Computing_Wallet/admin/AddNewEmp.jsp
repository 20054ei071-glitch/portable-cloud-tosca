<jsp:useBean id="mybean" class="Common.GetData">
</jsp:useBean>
<%
  mybean.doPost(request,response);
%>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1" />
	<script type="text/JavaScript" src="script/script.js"></script>	
	<script language="javascript" src="script/trim.js"></script>
	<link rel="stylesheet" href="CSS/style.css" type="text/css" />
	<SCRIPT type="text/javascript">
    window.history.forward();
    function noBack() { window.history.forward(); }
</SCRIPT>
<script language="javascript">
   function validate()
     {
	    if(document.AddNewEmp.empname.value=="")
		{
       	   alert("Enter The Employee Name");
		   document.AddNewEmp.empname.focus();
		   return false;
		}
		if(document.AddNewEmp.empdesgn.value=="")
		{
       	   alert("Enter The Employee Designation");
		   document.AddNewEmp.empdesgn.focus();
		   return false;
		}
		if(document.AddNewEmp.team.value=="0")
		{
       	   alert("Select The Team For employee");
		   document.AddNewEmp.team.focus();
		   return false;
		}
		if(document.AddNewEmp.permission.value=="0")
		{
       	   alert("Select The Permission to employee");
		   document.AddNewEmp.permission.focus();
		   return false;
		}
		if(document.AddNewEmp.emploginid.value=="")
		{
       	   alert("Enter The Employee Login ID");
		   document.AddNewEmp.emploginid.focus();
		   return false;
		}
		if(!isEmail(document.AddNewEmp.empmail.value))
		{
       	   alert("InValid Mai ID");
		   document.AddNewEmp.empmail.value="";
		   document.AddNewEmp.empmail.focus();
		   return false;
		}
		if(document.AddNewEmp.emploginpwd.value=="")
		{
       	   alert("Click to Generate Password");
		   document.AddNewEmp.emploginpwd.focus();
		   return false;
		}
		if(document.AddNewEmp.empsecurepwd.value=="")
		{
       	   alert("Click to Secure Password");
		   document.AddNewEmp.empsecurepwd.focus();
		   return false;
		}		
		return true;
	 }
	 
	// Generating The Unique Password
	  
	   function GeneratePwd()
     {
	    
	var xmlHttp;
	 		
	try
    {  
      // Firefox, Opera 8.0+, Safari 
         xmlHttp=new XMLHttpRequest(); 
        
     }
  	catch (e)
    {    
    // Internet Explorer  
    
	  try
      {      
      xmlHttp=new ActiveXObject("Msxml2.XMLHTTP");     
	  }
    	catch (e)
      {
      
      try
        {        
        xmlHttp=new ActiveXObject("Microsoft.XMLHTTP"); 
       
        
      }
      catch (e)
        {   
        
     alert("Your browser does not support AJAX!");        
     return false;      
       }

       
     }
	
}

    xmlHttp.onreadystatechange=function()
    {
      if(xmlHttp.readyState==4)
      {
		
      	
      		restext=xmlHttp.responseText;
      	 	check=restext.trim();
			      	  	
			document.AddNewEmp.emploginpwd.value=check;
       	 	
       }
     }
    
  		
  		
     	xmlHttp.open("POST","GeneratePassword.jsp",true);
     	
    	//xmlHttp.open("POST","timeajax.jsp",true);
    	xmlHttp.send(null);
	 }
	 


	// Generating The secure Password
	  
	   function GenerateSecurePwd()
     {
	    
	var xmlHttp;
	 		
	try
    {  
      // Firefox, Opera 8.0+, Safari 
         xmlHttp=new XMLHttpRequest(); 
        
     }
  	catch (e)
    {    
    // Internet Explorer  
    
	  try
      {      
      xmlHttp=new ActiveXObject("Msxml2.XMLHTTP");     
	  }
    	catch (e)
      {
      
      try
        {        
        xmlHttp=new ActiveXObject("Microsoft.XMLHTTP"); 
       
        
      }
      catch (e)
        {   
        
     alert("Your browser does not support AJAX!");        
     return false;      
       }

       
     }
	
}

    xmlHttp.onreadystatechange=function()
    {
      if(xmlHttp.readyState==4)
      {
		
      	
      		restext=xmlHttp.responseText;
      	 	check=restext.trim();
			      	  	
			document.AddNewEmp.empsecurepwd.value=check;
       	 	
       }
     }
    
  		
  		
     	xmlHttp.open("POST","GeneratePassword.jsp",true);
     	
    	//xmlHttp.open("POST","timeajax.jsp",true);
    	xmlHttp.send(null);
	 }
	 

// Checking The  user Name

function Checkavailability() 
{
	if(document.AddNewEmp.emploginid.value=="")
		{
       	   alert("Employee Login ID Should Not Be Empty");
		   document.AddNewEmp.emploginid.focus();
		 }
	else
	{

	var xmlHttp;
	 		
	try
    {  
      // Firefox, Opera 8.0+, Safari 
         xmlHttp=new XMLHttpRequest(); 
        
     }
  	catch (e)
    {    
    // Internet Explorer  
    
	  try
      {      
      xmlHttp=new ActiveXObject("Msxml2.XMLHTTP");     
	  }
    	catch (e)
      {
      
      try
        {        
        xmlHttp=new ActiveXObject("Microsoft.XMLHTTP"); 
       
        
      }
      catch (e)
        {   
        
     alert("Your browser does not support AJAX!");        
     return false;      
       }

       
     }
	
}

    xmlHttp.onreadystatechange=function()
    {
      if(xmlHttp.readyState==4)
      {
		
      	
      		restext=xmlHttp.responseText;
      	 	check=restext.trim();
			
      	  	var test= "<font color=#CC3333 >"+restext;
			document.getElementById("available").innerHTML=test;
       		if(check=="Requested Login ID is not  available")
			{
				
				document.AddNewEmp.emploginid.value="";
				document.AddNewEmp.emploginid.focus();
			}
       }
     }
    
  		var textval=document.AddNewEmp.emploginid.value; 
  		
     	xmlHttp.open("POST","Checkavailability.jsp?emp_nam="+textval,true);
     	
    	//xmlHttp.open("POST","timeajax.jsp",true);
    	xmlHttp.send(null);
    }	
  }	  	 
	 
</script>
</head>
<%
if(session.getAttribute("login_id")==null ||session.getAttribute("login_id")=="" )
{
   response.sendRedirect("index.jsp");
  }
%>
<body  onload="MM_preloadImages('image/menus.gif','image/menusf.gif','image/freea.gif','image/aboutb.gif')"onload="noBack();"
    onpageshow="if (event.persisted) noBack();" onunload="">
<div id="fullpage">
       <div id="header"><jsp:include page="header.jsp" /></div> <div id="midtop">
									 <div id="midtopee">
									     <div id="blink">
										    <a href="OrgAdminHandler.jsp" class="current">Home</a>
										
									     </div>
								     </div>
							   </div>
													      
  <div id="midcont">
  <table>
					  <tr>
					    <td>&nbsp;</td>
					    <td align="right">&nbsp;&nbsp;</td>
      </tr>
	  <tr><td colspan="2">&nbsp;</td></tr>
					  <tr>
					    <td valign="top">
						<table width="238">
						   <tr bgcolor="#FFFFFF">
						     <td align="center">Organization Admin Process </td>
					       </tr>
						   <tr><td>&nbsp;</td></tr>
						   <tr align="center">
						     <td><a href="OrgAdminHandler.jsp">Home</a></td>
					      </tr>
						    <tr><td>&nbsp;</td></tr>
						   <tr align="center">
						     <td><a href="OrgChangePassword.jsp">Change Password </a></td>
					      </tr>
						    <tr><td>&nbsp;</td></tr>
						   <tr align="center">
						     <td><a href="CreateNewTeam.jsp">Create Team </a></td>
					      </tr>
						    <tr><td>&nbsp;</td></tr>
						   <tr align="center">
						     <td><a href="AddNewEmp.jsp">Add New Employees </a></td>
					      </tr>
						   <tr>
						     <td>&nbsp;</td>
					      </tr>
						   <tr>
						      <td width="202" align="center"><a href="ViewEmployees.jsp">View Employees </a></td>
						   </tr>
						</table>
						</td>
					    <td valign="top">
					     <form name="AddNewEmp" method="post" action="ActionAddNewEmp.jsp" onsubmit="return validate();"> 
					     <table width="525" cellpadding="2" cellspacing="2">
						   <tr>
					        <td colspan="3" align="center" class="topcon">Add New Employee </td>
					        </tr>
							<tr><td colspan="3">&nbsp;</td></tr>
					      <tr>
					        <td align="right" class="topcon">Employee Name </td>
					        <td align="center" class="topcon"><strong>:</strong></td>
					        <td align="left" class="topcon"><label>
					          <input name="empname" type="text" id="empname" />
					        </label></td>
					        </tr>
					      <tr>
					        <td align="right" class="topcon">Employee Desgination</td>
					        <td align="center" class="topcon"><strong>:</strong></td>
					        <td align="left" class="topcon"><input name="empdesgn" type="text" id="empdesgn" /></td>
					        </tr>
					      <tr>
					        <td align="right" class="topcon">Select The Team </td>
					        <td align="center" class="topcon"><strong>:</strong></td>
					        <td align="left" class="topcon"><select name="team" id="team">
                              <%=mybean.getMstTeam()%>
                                                        </select></td>
				           </tr>
					      <tr>
					        <td align="right" class="topcon">Select The Rights Level </td>
					        <td align="center" class="topcon"><strong>:</strong></td>
					        <td align="left" class="topcon">
							<select name="permission">
							  			  <%=mybean.getMstPermission()%>
							</select></td>
					        </tr>
					      <tr>
					        <td colspan="3" align="center" class="topcon">Login Details <div id="available"></div></td>
					        </tr>
					      <tr>
					        <td align="right" class="topcon">Employee Login ID </td>
					        <td align="center" class="topcon"><strong>:</strong></td>
					        <td align="left" class="topcon"><input name="emploginid" type="text" id="emploginid" />
				              <a href="javascript:Checkavailability();">Check</a></td>
					        </tr>
					      <tr>
					        <td align="right" class="topcon">Employee Mail ID </td>
					        <td align="center" class="topcon"><strong>:</strong></td>
					        <td align="left" class="topcon"><label>
					          <input name="empmail" type="text" id="empmail" onfocus="Checkavailability();"/>
					        </label></td>
					        </tr>
					      <tr>
					        <td width="180" align="right" class="topcon">Employee Login Pwd </td>
					        <td width="13" align="center" class="topcon"><strong>:</strong></td>
					        <td width="310" align="left" class="topcon"><input name="emploginpwd" type="text" id="emploginpwd" />
				            <a href="javascript:GeneratePwd();">Generate Password</a></td>
					      </tr>
					       <tr>
					        <td width="180" align="right" class="topcon">Employee Secure Pwd </td>
					        <td width="13" align="center" class="topcon"><strong>:</strong></td>
					        <td width="310" align="left" class="topcon"><input name="empsecurepwd" type="text" id="empsecurepwd" />
				            <a href="javascript:GenerateSecurePwd();">Secure Password</a></td>
					      </tr>
					      <tr>
					        <td align="left" class="topcon">&nbsp;</td>
					        <td align="left" class="topcon">&nbsp;</td>
					        <td align="left" class="topcon">&nbsp;</td>
					        </tr>
					      <tr>
					        <td align="left" class="topcon">&nbsp;</td>
					        <td align="left" class="topcon">&nbsp;</td>
					        <td align="left" class="topcon"><label>
					          <input type="submit" name="Submit" value="Create" />
					        </label></td>
					      </tr></table>
					     </form></td></tr>
					  <tr>  <td>&nbsp;</td>  <td>&nbsp;</td>  </tr>
					  <tr>  <td width="208">&nbsp;</td>  
					  <td width="560">&nbsp;</td> 
					  </tr>
					</table>
  </div>
					
		<div id="footer"> <jsp:include page="footer.jsp" /> </div>
				
</div>
</body>
</html>