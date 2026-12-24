<html>
<head>
<title>Eat orders online </title>
<!-- ---------------- W3SITER.JSP ------------------ -->
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8" />
<meta name="author" content="Lev Fainstein" />
<meta name="copyright" content="Lev On Line" />
<meta name="description" content="Eat orders online, food orders online ,delivery, orders online software " />

<meta name="keywords" content="food ,order ,eat, orders ,online ,on-line,lev, delivery, taw, restaurant, pizza, pizzeriya, sandwich, launch, software ,busyness, web ,design" />
<meta name="robots" content="index,follow" />

<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG S JBOLD=$G(JB) K JB' />
<m:setSessionId expr='$$^%W1SsID("W3ORD")' />
<m:exec expr='I $G(JBOLD),$D(^[$$^%W1UCI(JB)]W3PRM("COLOR",JBOLD)) S ^[$$^%W1UCI(JB)]W3PRM("COLOR",JB)=^[$$^%W1UCI(JB)]W3PRM("COLOR",JBOLD) K JBOLD' />
<m:exec expr='K MSD,W3CSS D KILL^%W1PRM("MSD") D ^W3CSS' />
<m:exec expr='D ^%W1ENTCN("W3SITER",$G(%REM,"UNKNOWN"))' />

<%@ include file="w800.jsp" %>

<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="w3tomenu.jsp" %>

function ToDemo()
{
 ToMenu('4')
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

<body style="background-color:#f3f3f3" onUnload="OnUnload()" onLoad="OnLoad()">
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W3ORD")' />
</m:if>
<m:exec expr='K MSD N %W1LNG S %W1LNG="R" D ^%L1WEBHD("LEVONLINE")' />
<br>
<div align="center">
<table dir="LTR" width="90%" border=0 style="font-size:<m:out expr='$$^W3FSZ' />;color:#cc0000">
<tr>
 <td align="right"><a href="#C1" style="color:black"><m:out expr='$$^%W1DICT("ABOUTUS","","R")' /></a>&nbsp;|</td>
 <td align="center"><a href="#C2" style="color:black"><m:out expr='$$^%W1DICT("ABOUTPRODUCT","","R")' /></a>&nbsp;|</td>
 <td align="left"><a href="#C3" style="color:black"><m:out expr='$$^%W1DICT("DEMO","","R")' /></a>&nbsp;|</td>
 <td align="left"><a href="#C4" style="color:black"><m:out expr='$$^%W1DICT("FAQ","","R")' /></a>&nbsp;|</td>
 <td align="left"><a href="#C5" style="color:black" ><m:out expr='$$^%W1DICT("CONTACTUS","","R")' /></a></td>
</tr>
</table>
</div>
<br>
<m:exec expr='N %W1LNG S %W1LNG="R" D ^W3SITE' />
</m:session>
</body>
</html>


