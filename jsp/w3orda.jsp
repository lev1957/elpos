<html>
<!-- -------------------- w4orda.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>
<m:if expr='+$G(JB)=0' >
 <m:setSessionId expr='$$^%W1SsID("W3ORDA")' />
</m:if>

<style>
td {
 border:1px grey dotted
}
</style>

<script>
<%@ include file="w1prcb.jsp" %>

function ClickPnim()
{
 var pnim=<m:out expr='+$G(%ARG("PNIM"))' />
 var hrf=self.location.href
 hrf=HrefWithoutPrmS(hrf,"&PNIM")
 hrf=hrf+"&PNIM="+(1-pnim)
self.location.replace(hrf)
}

function Back()
{
 self.close()
}
</script>
</head>

<body>
<m:exec expr='D ^W3ORDA' />

</body>
</m:session>
</html>


















































































































































































