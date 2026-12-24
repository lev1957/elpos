<html>
<head>
<title>Eat orders online - Software for restaurant, pizzeria etc.</title>
<!-- ---------------- W3SITE.JSP ------------------ -->
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8" />
<meta name="author" content="Lev Fainstein" />
<meta name="copyright" content="Lev On Line" />
<meta name="description" content="Eat orders online, food orders online ,delivery, orders online software , lev online, lev on-line" />

<meta name="keywords" content="food ,order ,eat, orders ,online ,on-line,lev, delivery, taw, restaurant, pizza, pizzeriya, sandwich, launch, software ,busyness, web ,design ,software" />
<meta name="robots" content="index,follow" />

<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG S JBOLD=$G(JB) K JB' />
<m:setSessionId expr='$$^%W1SsID("W3ORD")' />
<m:exec expr='I $G(JBOLD),$D(^[$$^%W1UCI(JB)]W3PRM("COLOR",JBOLD)) S ^[$$^%W1UCI(JB)]W3PRM("COLOR",JB)=^[$$^%W1UCI(JB)]W3PRM("COLOR",JBOLD) K JBOLD' />
<m:exec expr='K MSD,W3CSS D PUT^%W1PRM("COLOR","RW") D KILL^%W1PRM("MSD") D ^W3CSS' />
<m:exec expr='D ^%W1ENTCN("W3SITE",$G(%REM,"UNKNOWN"))' />

<%@ include file="w800.jsp" %>

<style>
 span { color:blue }
</style>

<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="w3tomenu.jsp" %>

function ToDemo()
{
 ToMenu("99999","RW")
}

function OnUnload()
 {
 }

function OnLoad()
 {
  <m:if expr='$D(%ARG("MAIN"))=0&($G(^[$$^W3MAIN]W3MAIN("WEB"))[".2order.")'>
    self.location.replace("<m:out expr='$$SITE^W3MAIN' />")
  </m:if>
 }
</script>
</head>

<body style="background-color:#f3f3f3" onLoad="OnLoad()" onUnload="OnUnload()">
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W3ORD")' />
</m:if>

<m:exec expr='D ^%L1WEBHD("LEVONLINE")' />

<br>
<div align="center">
<table dir="<m:out expr='$$^%W1DIR' />" border="0" width="80%" style="font-size:<m:out expr='$$^W3FSZ(16)' />;color:#cc0000">
<tr>
 <td width="15%"><a href="#C1" style="color:black"><m:out expr='$$^%W1DICT("ABOUTUS")' /></a>&nbsp;&nbsp;&nbsp;&nbsp;|</span></td>
 <td width="18%"><a href="#C2" style="color:black"><m:out expr='$$^%W1DICT("ABOUTPRODUCT")' /></a>&nbsp;&nbsp;&nbsp;&nbsp;|</td>
 <td width="12%"><a href="#C3" style="color:black"><m:out expr='$$^%W1DICT("DEMO")' /></a>&nbsp;&nbsp;&nbsp;&nbsp;|</td>
 <td width="30%"><a href="#C4" style="color:black"><m:out expr='$$^%W1DICT("FAQ")' /></a>&nbsp;&nbsp;&nbsp;&nbsp;|</td>
 <td><a href="#C5" style="color:black"><m:out expr='$$^%W1DICT("CONTACTUS")' /></a></td>
</tr>
</table>
</div>
<br>
<m:exec expr='D ^W3SITE' />
</m:session>
</body>
</html>
