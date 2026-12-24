<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<!-- saved from url=(0014)about:internet -->
<html>

<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>Shimushit Main Page שימושית </title>

<meta name="keywords" content="shimushit,business management, POS, CSR,software,,ניהול העסק,נהול עסק ממוחשב,הנהלת עסק ממוחשבת,הנהלת חשבונות,נהול מסמכיםת,נהול עסק ממוחשב, הנהלת חשבונות ממוחשב
נהול מסמכים,נהול מסמכים ממוחשב,הנהלת עסק,הנהלת העסק,דוחות,חשבוניות,קבלות,חשבוניות מס קבלה,תוכנה,אינטרנט,נהול העסק,שימושית">


<head>
<link rel="stylesheet" type="text/css" href="w3shm.css" />

<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<m:setSessionId expr='$$^%W1SsID("W3SHM")' />

<script>
<%@ include file="w1procg.jsp" %>

function ToMenu(arg)
{
 if (typeof arg == 'undefined' ) arg=''
 to="w3shm.jsp?JB="+GetJB()
 if ( arg.length > 0 ) to=to+"&PRM="+arg
 self.location.replace(to)
}

function ToDemo()
{
 //var to="http://www.2order.org/mumps-examples/jsp/w4lkh.jsp?MSD=99999&NEW=1"
 var to="w4lkh.jsp?MSD=99999&NEW=1"
 self.location.replace(to)
}

function OnLoad()
{
 <m:if expr='$G(%ARG("PRM"))="PROD"'>
  GetId("Body").style.height="1600px"
  GetId("White").style.height="1400px"
  GetId("tdprod").style.color="#cc0000"
  return 
 </m:if>

 <m:if expr='$G(%ARG("PRM"))="DEMO"'>
  GetId("Body").style.height="900px"
  GetId("tddemo").style.color="#cc0000"
  return
 </m:if>

 <m:if expr='$G(%ARG("PRM"))="PRICE"'>
  GetId("Body").style.height="1400px"
  GetId("White").style.height="1150px"
  GetId("tdprice").style.color="#cc0000"
  return
 </m:if>

 <m:if expr='$G(%ARG("PRM"))="CON"'>
  GetId("tdcon").style.color="#cc0000"
  GetId("Body").style.height="900px"
  return
 </m:if>

  GetId("tdmain").style.color="#cc0000"
  GetId("Body").style.height="900px"
}
</script>

</head>


<body id="Body" onLoad='OnLoad()' >

<div id="LevOnLine" >
 <div id="LevLogo" ><a href="<m:out expr='$$SITE^W3MAIN' />" target="_blank"><m:out expr='$$^%W1DICT("LEVMAIN")' /></a></div>
</div>


<div id="Shimushit" align="center">
 <div id="divshm" align="center">
 <table id="tblshm" dir="<m:out expr='$$^%W1DIR' />" >
  <tr>
   <td id="tdshm1">
    <m:out expr='$$^%W1DICT("SHIMUSHIT")' />
   </td>
  </tr>
  <tr>
   <td id="tdshm2">
    <m:out expr='$$^%W1DICT("BUISINESSMANAGEMENTPROGRAMM")' />
   </td>
  </tr>
 </table> 
 </div>
</div>

<div id="Menu" align="center">
<table id="tblmenu" dir="<m:out expr='$$^%W1DIR' />" border="0" >
<tr>
 <td width="20%" id="tdmain" onClick="ToMenu('')"><m:out expr='$$^%W1DICT("MAINPAGE")' /></td>
 <td width="20%" id="tdprod" onClick="ToMenu('PROD')" ><m:out expr='$$^%W1DICT("ABOUTPRODUCT")' /></td>
 <td width="20%" id="tddemo" onClick="ToMenu('DEMO')"><m:out expr='$$^%W1DICT("DEMO")' /></td>
 <td width="20%" id="tdprice" onClick="ToMenu('PRICE')"><m:out expr='$$^%W1DICT("PRICELIST")' /></td>
 <td id="tdcon" onClick="ToMenu('CON')"><m:out expr='$$^%W1DICT("CONTACTUS")' /></td>
</tr>
</table>
</div>

<div id="White" >
<img src="w3shmwhite.png">

<table id="tblwhite" dir="RTL" border="0" > 
 <tr>
  <td id="tdwhite1" valign="top">                    
   <m:exec expr='D ^W3SHM($G(%ARG("PRM")))' />

   <m:if expr='$G(%ARG("PRM"))="DEMO"' >
    <br><br>&nbsp;
    <a href="w4lkh.jsp?MSD=99999&NEW=1" target="_blank" >
    <input type="button" value="<m:out expr='$$^%W1DICT("DEMOSP")' />" >
    </a>
   </m:if>

   <m:if expr='$G(%ARG("PRM"))="CON"' >
    <m:out expr='$$^%W1DICT("EMAIL")' /> :
    <a href="mailto:lev1957@gmail.com" style="color:blue" >lev1957@gmail.com
    </a>
   </m:if>
  </td>
  <td id="tdwhite2" valign="top">
   <img id="imgcoin" src="w3shmcoin.png" style="top:20px;left:20px;width:100%;height:50%;z-index:200"/>
  </td>
 </tr>
</table> 
</div>


</m:session>
</body>
</html>

