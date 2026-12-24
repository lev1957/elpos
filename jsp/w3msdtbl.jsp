
<html>
<!-- ------------------ w3msdtbl.jsp ------------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<title>Restaurant List</title>
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0'>
 <m:setSessionId expr='$$^%W1SsID("W3MSD")' />
</m:if>
<m:exec expr='D:$$MMCC^W4PRM&$$GETP^%W1PRM("MSDR0") PUT^%W1PRM("MSDR",$$GETP^%W1PRM("MSDR0")) ' />

<style>
 body { height:98% }
</style>

<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="w3tomenu.jsp" %>

function OnLoad()
{
 var myhrf=self.location.href
 var hrf=parent.location.href
} 
</script>

</head>

<body height="100%"
 style="<m:out expr='$$BGBODY^W3MSD(+$G(%ARG("MSDR")))' />"
 onLoad="OnLoad()"
>

<m:exec expr='D ^W3MSD(+$G(%ARG("MSDR")))' />

</m:session>
</body>

</html>























































