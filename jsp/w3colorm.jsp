<html>
<head>
<title>Site colors definition</title>
<!-- ---------------------- W3COLORM.JSP ------------------ -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<m:setSessionId expr='$$^%W1SsID("W3ORD")' />
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W3COLORM" D ^%W1ARG D KILL^%W1PRM("W4SPVKEY") D PUT^%W1PRM("DLVCSR","WEB")' />
<%@ include file="w800.jsp" %>

<m:if expr='$G(%ARG("PR800"))'>
<frameset rows="20%,300px" frameborder="0">
</m:if>
<m:if expr='+$G(%ARG("PR800"))=0'>
<frameset rows="80px,85%" frameborder="0">
</m:if>

 <frame scrolling="no" src="w3colorhd.jsp?JB=<m:out expr='$G(JB)' />" name="hd"/>
 <frame src="w3colorbd.jsp" name="bd" />
</frameset>

</m:session>
</html>







