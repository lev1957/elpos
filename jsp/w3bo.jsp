<html>
<head>
<title>Orders online - back office</title>
<!-- ---------------------- W3BO.JSP ------------------ -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG S JBOLD=$G(JB) K JB,%ARG("JB")' />
<m:setSessionId expr='$$^%W1SsID("W3ORD")' />

<%@ include file="w800.jsp" %>

<m:if expr='$G(%ARG("MSD"))' >
  <m:exec expr='D PUT^%W1PRM("MSD",%ARG("MSD"))' />
</m:if>
<m:if expr='$G(%ARG("OUTCOMP"))' >
  <m:exec expr='D PUT^%W1PRM("OUTCOMP",%ARG("OUTCOMP"))' />
</m:if>
<m:if expr='$G(%ARG("PR800"))'>
<frameset rows="15%,85%" frameborder="0">
</m:if>
<m:if expr='+$G(%ARG("PR800"))=0'>
<frameset rows="10%,90%" frameborder="0">
</m:if>
 <m:if expr='+$$TELEPHONE^W4PRM=0' >
  <frame scrolling="no" src="w3bohd.jsp?JB=<m:out expr='$G(JB)' />&MSD=<m:out expr='$G(%ARG("MSD"))' />" name="hd"/>
 </m:if>
 <m:if expr='+$$TELEPHONE^W4PRM' >
  <frame scrolling="no" src="w3bocchd.jsp?JB=<m:out expr='$G(JB)' />&MSD=<m:out expr='$G(%ARG("MSD"))' />" name="hd"/>
 </m:if>

 <frame src="w3bobd.jsp?JB=<m:out expr='$G(JB)' />&MSD=<m:out expr='$G(%ARG("MSD"))' />" name="bd"/>
</frameset>

</m:session>
</html>







