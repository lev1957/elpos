<html>
<head>
<title>Orders online - back office for list of restaurantsS</title>
<!-- ---------------------- W3BOR.JSP ------------------ -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<m:if expr='+$G(%ARG("CALLCENTER"))=0&(+$$DLVWEB^W4DLVCSR=0)'>
 <m:exec expr='K:+$G(%ARG("OLD"))=0 JB,%ARG("JB") S:$G(%ARG("JB")) JB=%ARG("JB")' />
</m:if>

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W3ORD")' />
</m:if>

<%@ include file="w800.jsp" %>

<m:exec expr='D INIT^W3BOR' />
 <frameset rows="120px,80%" frameborder="0">

 <m:if expr='+$$DLVWEB^W4DLVCSR=0' >
  <frame scrolling="no" src="w3bohdr.jsp?JB=<m:out expr='$G(JB)' />&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&MKR=<m:out expr='$G(%ARG("MKR"))' />" name="hd"/>
 </m:if>

 <m:if expr='+$$DLVWEB^W4DLVCSR' >
  <frame scrolling="no" src="w3bocchd1.jsp?JB=<m:out expr='$G(JB)' />&MSDR=<m:out expr='$$MSDR^W4PRM' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&OLD=<m:out expr='$G(%ARG("OLD"))' />&MMCC=<m:out expr='$G(%ARG("MMCC"))' />" name="hd"/>
 </m:if>

 <frame src="w3bobd.jsp?JB=<m:out expr='$G(JB)' />&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MKR=<m:out expr='$G(%ARG("MKR"))' />" name="bd"/>
</frameset>

</m:session>
</html>








