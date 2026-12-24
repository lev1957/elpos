<html>
<head>
<!-- ---------------------- W4NETTIMDLV.JSP ------------------ -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4NET")' />
</m:if>

 <frameset rows="110px,82%" frameborder="0">

  <frame scrolling="no" src="w4nettimdlvhd.jsp?JB=<m:out expr='$G(JB)' />&MSDR=<m:out expr='$G(%ARG("MSDR"))' />" name="hd"/>

 <frame src="w4nettimdlvbd.jsp?JB=<m:out expr='$G(JB)' />" name="bd"/>
</frameset>

</m:session>
</html>








