<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
	<head>
		<meta http-equiv="Content-Type"
			content="text/html; charset=iso-8859-1" />
		<script type="text/JavaScript" src="script/script.js"></script>
		<script type="text/JavaScript" src="script/trim.js"></script>
		<link rel="stylesheet" href="CSS/style.css" type="text/css" />
		<SCRIPT type="text/javascript">
    window.history.forward();
    function noBack() { window.history.forward(); }
</SCRIPT>
<script language="javascript">
 
   function validate()
     {
	     if(document.AddOrgan.organizationname.value=="")
		   {
		      alert("Enter The Organization  Name");
			  document.AddOrgan.organizationname.focus();
			  return false;
		   }
		   if(document.AddOrgan.address.value=="")
		   {
		      alert("Enter The Address  Name");
			  document.AddOrgan.address.focus();
			  return false;
		   }
		   if(document.AddOrgan.contact.value=="")
		   {
		      alert("Enter The Contact Number");
			  document.AddOrgan.contact.focus();
			  return false;
		   }
		    if(document.AddOrgan.website.value=="")
		   {
		      alert("Enter The Website Name");
			  document.AddOrgan.website.focus();
			  return false;
		   }
		   if(!isEmail(document.AddOrgan.email.value))
		   {
		      alert("Invalid Maild Address");
			  document.AddOrgan.email.focus();
			  return false;
		   }
		    if(document.AddOrgan.arganname.value=="")
		   {
		      alert("Enter The Organization Admin Name");
			  document.AddOrgan.arganname.focus();
			  return false;
		   }
		   if(document.AddOrgan.organusername.value=="")
		   {
		      alert("Enter The User Name");
			  document.AddOrgan.organusername.focus();
			  return false;
		   }
		    if(document.AddOrgan.orgLoginPwd.value=="")
		   {
		      alert("Click To Generate Password");
			  document.AddOrgan.orgLoginPwd.focus();
			  return false;
		   }
		   if(document.AddOrgan.arganname.value != document.AddOrgan.organusername.value)
		   {
		     alert("Your Organization Admin Name and User Name do not match");
			  document.AddOrgan.organusername.focus();
			  return false;
		   }
		 return true;
	 }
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
			document.AddOrgan.orgLoginPwd.value=check;
       }
     }
     	xmlHttp.open("POST","GeneratePassword.jsp",true);
     	
    	//xmlHttp.open("POST","timeajax.jsp",true);
    	xmlHttp.send(null);
	 }
	 
// Checking Mail

       function mobile()
        {
            var x = document.AddOrgan.contact.value;
            var y = document.AddOrgan.contact.value;
           if(isNaN(x)||x.indexOf(" ")!=-1)
           {
              alert("Enter numeric value")
              return false;
           }
           if (x.length>10)
           {
                alert("enter 10 characters");
                document.AddOrgan.contact.focus();
                return false;
                
           }
      

           if(isNaN(y)||y.indexOf(" ")!=-1)
           {
              alert("Enter numeric value")
              return false;
           }
           if (y.length>10)
           {
                alert("enter 10 characters");
                return false;
           }
           if (y.charAt(0)!="9")
           {
                alert("it should start with 9 ");
                return false
           }
        }


function ChkMail() 
{
	if(document.AddOrgan.email.value=="")
		{
       	   alert("Mail ID Should Not Be Empty");
       	document.AddOrgan.email.focus();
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
       		if(check=="Mail ID is not  available")
			{
				
       			document.AddOrgan.email.value="";
       			document.AddOrgan.email.focus();
			}
       }
     }
    
  		var textval=document.AddOrgan.email.value; 
  		
     	xmlHttp.open("POST","CheckMailavail.jsp?mailid="+textval,true);
     	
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
	<body onload="MM_preloadImages('image/menus.gif','image/menusf.gif','image/freea.gif','image/aboutb.gif')" onload="noBack();"
    onpageshow="if (event.persisted) noBack();" onunload="">
		<div id="fullpage">
			<div id="header"> <jsp:include page="header.jsp" />	</div> <div id="midtop">
									 <div id="midtopee">
									     <div id="blink">
										    <a href="AdminHandler.jsp" class="current">Home</a>
										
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
				<table width="230" align="center">
						   <tr bgcolor="#FFFFFF">
						     <td align="center">Admin Process </td>
					      </tr>
						  <tr><td>&nbsp;</td></tr>
						   <tr align="center">
						     <td><div align="center"><a href="AddNewOrganization.jsp">Add New Organization </a></div></td>
							 
						     					      </tr>
						    <tr><td>&nbsp;</td></tr> 					      
						     					   <tr align="center">
						     <td><div align="center"><a href="ViewOrganization.jsp">View Organization</a></div></td>
						     					      </tr>   
													   <tr><td>&nbsp;</td></tr> 	
						   <tr>
						      <td align="center"><div align="center"><a href="BlockAccountDetails.jsp">Block The Account </a></div></td>
						   </tr>
						</table>
				</td>
				<td valign="top">
				<form name="AddOrgan" method="post"	action="ActAddOrganization.jsp" onsubmit="return validate();">
				<table>
					<tr><td colspan="3" align="center">
						<strong>Adding New Organization </strong>
						</td>
					</tr>
					<tr><td colspan="3"><div id="available" align="center"></div></td></tr>
				    <tr>
						<td align="right">Organization name	</td>
						<td align="center"><strong>:</strong> </td>
						<td><label>	<input name="organizationname" type="text" id="organizationname" size="50" />
							</label></td>
					</tr>
					<tr><td align="right">Address</td>
					    <td align="center"><strong>:</strong></td>
						<td><label>	<textarea name="address" id="address"></textarea></label>
							</td>
					</tr>
					<tr><td align="right">Phone or Mobile Number</td>
						<td align="center"><strong>:</strong></td>
						<td><label><input name="contact" type="text" id="contact" size="10"  onchange="javascript:mobile();" /></label>
							</td>
					</tr>
					<tr><td align="right">Company Website</td>
						<td align="center"><strong>:</strong></td>
						<td><input name="website" type="text" id="website" size="30" /></td>
					</tr>
					<tr><td align="right">Contact Email Address	</td>
						<td align="center"><strong>:</strong></td>
						<td><input name="email" type="text" id="email" /></td>
					</tr>
					<tr><td align="right">Organization AdminName</td>
						<td align="center"><strong>:</strong></td>
						<td><input name="arganname" type="text" id="arganname" onfocus="javascript:ChkMail();"/></td>
					</tr>
					<tr><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td></tr>
					<tr><td colspan="3"><strong>Organization Login Details </strong></td></tr>
					<tr><td align="right">User Name</td><td><strong>:</strong></td>
						<td><input name="organusername" type="text" id="organusername" " />(Same as org admin)</td>
					</tr>
					<tr><td align="right">Password</td>
						<td align="center"><strong>:</strong></td>
						<td><input name="orgLoginPwd" type="text" id="orgLoginPwd" />
							<a href="javascript:GeneratePwd();">Generate Password </a>
						</td>
					</tr>
					<tr><td align="right">&nbsp;</td>
						<td align="center">&nbsp;</td>
						<td>&nbsp;</td>
					</tr>
					<tr><td align="right">&nbsp;</td>
						<td align="center">&nbsp;</td>
						<td><label><input type="submit" name="Submit" value="Register" />
							</label></td>
					</tr>
					
					<tr><td width="174" align="right">&nbsp;</td>
						<td width="18">&nbsp;</td>
						<td width="326">&nbsp;</td>
					</tr>
					<tr><td colspan="3">&nbsp;</td></tr>
					
			</table>
			</form>
			</td></tr>
			<tr><td width="225">&nbsp;</td><td width="543">&nbsp;</td></tr>
			</table>
			</div>
	<div id="footer"> <jsp:include page="footer.jsp" />	</div>
	</div>
	</body>
</html>