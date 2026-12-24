
<html>
<!-- ------------------ w5msdtbl.jsp ------------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<title>Restaurant List</title>
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0'>
 <m:setSessionId expr='$$^%W1SsID("W5MSD")' />
</m:if>
<script>
<%@ include file="w1proc.jsp" %>
function OnLoad()
{
 var myhrf=self.location.href
 var hrf=parent.location.href
} 
</script>

</head>

<body style="<m:out expr='$$BGBODY^W3MSD(+$G(%ARG("MSDR")))' />" onLoad="OnLoad()">

<m:exec expr='D ^W3MSD(+$G(%ARG("MSDR")))' />

</m:session>
</body>

</html>























































