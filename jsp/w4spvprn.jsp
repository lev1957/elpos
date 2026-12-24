<html>
<head>
<title>Create & update table</title>
<!-- ---------------- W4SPVPRN --------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<m:exec expr='S EEFROM="W4SPVPRN" D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4SPV")' />
</m:if>

<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W4SPVPRN" D ^W3CSS' />

<m:exec expr='I $G(%ARG("MSD")) D PUT^%W1PRM("MSD",%ARG("MSD"))' />

<script>

<%@ include file="w1proc.jsp" %>

function Exit()
{
  self.location.replace("w4tables.jsp?JB="+GetJB())
}

function OnLoad()
{
 <m:if expr='$G(%ARG("SHOW"))=0'>
  var hrf=parent.location.href
  var to="w4spvprn.jsp?"+ParseTxt(hrf,"?",2,2)
  //alert("to="+to)
  self.location.replace(to)
 </m:if>

 <m:if expr='($G(%ARG("SHOW"))=0)=0&(($G(%ARG("SCR"))="W4LEVPR")=0)'>
  var to="w4repback.jsp?JB="+GetJB()
  to=to+"&SHORT=<m:out expr='$G(%ARG("SHORT"))' />"
  to=to+"&ABCSORT=<m:out expr='$G(%ARG("ABCSORT"))' />"

  parent.hd.location.replace(to)
 </m:if>

 <m:if expr='($G(%ARG("SHOW"))=0)=0&($G(%ARG("SCR"))="W4LEVPR")'>
  var to="w4levprnhd.jsp?JB="+GetJB()
  parent.hd.location.replace(to)
 </m:if>
}

</script>
</head>

<body onLoad="OnLoad()">

<div align="center" >
 <m:exec expr='D ^W4SPVPRN($G(%ARG("SHORT")))' />
</div>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>





