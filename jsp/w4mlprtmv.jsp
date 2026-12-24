<html>
<!-- -------------------- w4mlprtmv.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4MHSPK")' />
</m:if>

<m:exec expr='S EEFROM="W4SPKMH" D ^%W1ARG,^W3CSS' /> 

<script>

<%@ include file="w1procg.jsp" %>

function ShowDoc(spk,dat,par)
{
 parent.ShowDoc(spk,dat,par)
}

function Back()
{
 BackHref("HRFSP",self)
}

</script>
</head>

<body style="background-color:white;color:black">

 <m:exec expr='D ^W4PRTMV' />

</body>
</m:session>
</html>


















































































































































































