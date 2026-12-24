<html>
<head>
<title>Net programms</title>
<!-- ---------------------- W3BOR.JSP ------------------ -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4NET")' />
</m:if>

<%@ include file="w800.jsp" %>

<m:exec expr='D INIT^W3BOR' />

 <frameset rows="140px,85%" frameborder="0">

  <frame scrolling="yes" src="w4nethd.jsp?JB=<m:out expr='$G(JB)' />&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&MKR=<m:out expr='$G(%ARG("MKR"))' />" name="hd"/>

   <frame src="w4netbd.jsp?JB=<m:out expr='$G(JB)' />&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MKR=<m:out expr='$G(%ARG("MKR"))' />" name="bd"/>
</frameset>

</m:session>
</html>








