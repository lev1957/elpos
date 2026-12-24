<html>
<head>
<title>CSR colors definition</title>
<!-- ---------------------- W4COLORM.JSP ------------------ -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<m:setSessionId expr='$$^%W1SsID("W3ORD")' />
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG D KILL^%W1PRM("W4SPVKEY") D PUT^%W1PRM("DLVCSR","WEB")' />
<%@ include file="w800.jsp" %>

<frameset rows="80px,85%" frameborder="0">

 <frame scrolling="no" src="w4colorhd.jsp?JB=<m:out expr='$G(JB)' />" name="hd"/>
 <frame src="w4colorbd.jsp" name="bd" />
</frameset>

</m:session>
</html>







