<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
	<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1" />
	<script type="text/JavaScript" src="script/script.js"></script>	
	<link rel="stylesheet" href="CSS/style.css" type="text/css" />
<script language="javascript">
</script>
<script language="javascript">
 
   function validate()
     {
	     if(document.ActionMail.orgemail.value=="")
		   {
		      alert("Enter The Organization Email Name");
			  document.ActionMail.orgemail.focus();
			  return false;
		   }
		   if(document.ActionMail.orgadminname.value=="")
		   {
		      alert("Enter The Address  Name");
			  document.ActionMail.orgadminname.focus();
			  return false;
		   }
		 return true;
	 }



function ChkMail() 
{
	if(document.ActionMail.orgemail.value=="")
		{
       	   alert("Mail ID Should Not Be Empty");
       	document.ActionMail.orgemail.focus();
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
				
       			document.ActionMail.orgemail.value="";
       			document.ActionMail.orgemail.focus();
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

<body  onload="MM_preloadImages('image/menus.gif','image/menusf.gif','image/freea.gif','image/aboutb.gif')">
<div id="fullpage">
  <div id="header"><jsp:include page="header.jsp" /></div>
     
                               			      
       <div id="midcont1" align="center" >
	  
   <form  name="ActionMail" method="post" action="ActionMail.jsp" onsubmit="return validate();">
  <table width="47%" style="border-color:#FF0000"> 
			
			 	<tr>
             	  <td height="25" colspan="2" class="topcon"><div align="center" id="ErrMsg" style="color:#F0382F"></div></td>
                </tr>
	            <tr>
	              <td height="24" colspan="2" align="center" class="topcon">Enter Email and Org Admin Name<br /></td>
               </tr>
	            <tr>
	              <td width="43%" height="24" align="center"><span class="topcon">Org Email</span></td>
	              <td width="43%" align="center"><span class="topcon">&nbsp;Org Admin Name</span></td>
               </tr>
	            <tr>
                  <td height="35">&nbsp;<input name="orgemail" type="text" id="orgemail" size="30"/></td>
                  <td>&nbsp;<input name="orgadminname" type="password" id="orgadminname" onfocus="javascript:ChkMail();" /></td>
                </tr>
                <tr>
                  <td height="33" class="topconb"><input type="hidden" name="key" value="1" /></td>
                  <td><label>
                    <input type="image" src="image/login.jpg" name="Submit" value="Submit" />
                  </label></td>
                </tr>
          
			 </table>     </form>
  </div>
					
		<div id="footer"> <jsp:include page="footer.jsp" /> </div>
				
</div>
</body>
</html>