<html>
<!-- ----------- w4cshlv2.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4CSHLV2")' />
</m:if>
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS,^W4CSS' />

<style>
 .green {
  color:green;
  font-size:<m:out expr='$$^W3FSZ(14)' />
 }
</style>

<script>
<%@ include file="w1proc.jsp" %>

function Back()
{
  <m:if expr='$G(%ARG("WIN"))="IFR"'>
   parent.ifrHide('MUST')
   return
  </m:if>

  BackHref("HRFC1",parent)
  return
}

function Print2CSR(dt,tim)
{
 var prm="w4cash.Print2CSR;"+dt+"^"+tim
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PRINT^W4CSHLV2(PRM) W 1' varName='PRM' varValue='prm' />
 MsgI("DONE")
}

function OnLoad()
{
}

function OnUnload()
{
}

</script>

</head>
<body onUnload='OnUnload()' onLoad='OnLoad()' >
<m:exec expr='D ^W4CSHLV2' />

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

</m:session>
</body>
</html>






