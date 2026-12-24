<html>
<!-- ----------- w4telmzv.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4BO")' />
</m:if>

<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^W3CSS,^W4CSS'  />

<style>
 td {
      font-size:<m:out expr='$$^W3FSZ(14)' />
    }
</style>

<script>
<%@ include file="w1prcg.jsp" %>

function Back()
{
  BackHref("TELBACK")
}

function OnLoad()
{
}
</script>

<body onLoad="OnLoad()" />
 <m:exec expr='D ^W4TELMZV' />
</body>
</m:session>
</html>



