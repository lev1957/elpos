<html>
<head>
<title>Orders online - back office for list of cities & districts</title>
<!-- ---------------------- W3CTR.JSP ------------------ -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W3CTR" D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W3ORD")' />
</m:if>
<%@ include file="w800.jsp" %>

<m:if expr='$G(%ARG("PR800"))'>
<frameset rows="22%,78%" frameborder="0">
</m:if>
<m:if expr='+$G(%ARG("PR800"))=0'>
<frameset rows="18%,82%" frameborder="0">
</m:if>
 <frame scrolling="no" src="w3ctrhd.jsp?JB=<m:out expr='+$G(JB)' />&MSD=<m:out expr='$G(%ARG("MSD"))' />" name="hd"/>
 <frame src="w3ctrbd.jsp?JB=<m:out expr='+$G(JB)' />&MSD=<m:out expr='$G(%ARG("MSD"))' />" name="bd"/>
</frameset>

</m:session>
</html>







