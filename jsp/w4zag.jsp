<html>
<!-- --------------------- W4ZAG ------------------ -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG' />

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W3ORD")' />
</m:if>

<m:exec expr='D INIT^W4ZAG' />

 <frameset id="frrow" rows = "*,<m:out expr='$$^W4KF(90)' />px" frameborder="0" framespacing="0" >

  <frame noresize="noresize" src ="w4hzord.jsp?JB=<m:out expr='+$G(JB)' />&JBFROM=<m:out expr='$$JBFROM^W4ZAG' />&ZAG=1&SCRY=<m:out expr='$G(%ARG("SCRY"))' />&FROMDV=<m:out expr='$G(%ARG("FROMDV"))' />" name="ord" id="idord"/>

  <frame noresize="noresize" scrolling="no" src ="w4menubt.jsp?JB=<m:out expr='+$G(JB)' />&JBFROM=<m:out expr='$$JBFROM^W4ZAG' />&ZAG=1" name="bot" id="idbot" />

 </frameset>
</m:session>
</html>







































































