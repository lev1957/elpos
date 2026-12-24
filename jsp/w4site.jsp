<html>
<head>
<title>Software for restaurant, pizzeria etc.</title>
<!-- ---------------- W4SITE.JSP ------------------ -->
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8" />
<meta name="author" content="Lev Fainstein" />
<meta name="copyright" content="Lev On Line" />
<meta name="description" content="Eat orders online, food orders online ,delivery, orders online software , lev online, lev on-line" />

<meta name="keywords" content="food ,order ,eat, orders ,online ,on-line,lev, delivery, taw, restaurant, pizza, pizzeriya, sandwich, launch, software ,busyness, web ,design ,software" />
<meta name="robots" content="index,follow" />

<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG' />
<m:setSessionId expr='$$^%W1SsID("W3ORD")' />
<m:exec expr='K MSD,W3CSS D KILL^%W1PRM("MSD") D ^W3CSS' />
<m:exec expr='D ^%W1ENTCN("W4SITE",$G(%REM,"UNKNOWN"))' />

<style>
 td {
  <m:out expr='$$RAD^W3CSM("6px")' />
 }
</style>

<script src="w1device.js" language="javascript"></script>
<script>

<%@ include file="w1proc.jsp" %>

function OnUnload()
{
}

function OnLoad()
{
 var hrf=self.location.href
 //alert("hrf="+hrf+"  height="+window.screen.availHeight+"  width="+window.screen.availWidth)
 if ( hrf.indexOf("TABLET") < 0 )
 {
  if ( device.tablet() )
  {
   hrf=hrf+"?TABLET=1"
   self.location.replace(hrf) 
   return
  }

  if ( device.mobile() )
  {
   hrf=hrf+"?TABLET=2"
   //alert("hrf="+hrf)
   self.location.replace(hrf) 
   return
  }
 }
}
</script>
</head>

<body style="background-color:black" onLoad="OnLoad()" onUnload="OnUnload()">

<br>
<div align="center">
<table>
<m:exec expr='D ^W4SITE' />
</m:session>
</body>
</html>
