<html>
<head>
<title>Net Delivery Time Reports</title>

<!--  -------------- w4nettim.jsp --------------- -->  

<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' /> 
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4ITREP")' />
</m:if>

<script>
<%@ include file="w1procg.jsp" %>
<%@ include file="w4nethdproc.jsp" %>

function DetailTimeReport()
{
  var to="w4nettimdlv.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))'/>&NETREP=1&FIRST=1"
  self.location.replace(to)
}

function ConcTimeReport()
{
  var to="w4dlvtim.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))'/>&RKZBR=1&RKZPR=1&FIRST=1"
  self.location.replace(to)
}

function ConcQnTimeReport()
{
  var to="w4dlvnet.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))'/>&RKZBR=1&RKZPR=1&FIRST=1"
  self.location.replace(to)
}

function Back()
{
 //alert("Back")
}

function OnLoad()
{
 var hrf=self.location.href
 PutHrf("REPBACK",GetStam())
 PutHrf("HRFREP",hrf)
}
</script>
</head>

<body onLoad="OnLoad()">
<m:exec expr='D ^W3CSS,^%W1WEBMN("NETTIM")' /> 

</m:session>
</body>
</html>





