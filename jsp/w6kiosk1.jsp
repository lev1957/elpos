<html>
<!-- --------------------- W6KIOSK1 ------------------ -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W3ORD")' />
</m:if>

<m:exec expr='D ^%W1ARG D PUT^%W1PRM("W6KIOSK",1)' />

<m:if expr='+$$1024^W4WDSCR=0' >
   <frameset cols = "15%,70%,15%" frameborder="0" framespacing="0" >
</m:if>

<m:if expr='+$$1024^W4WDSCR' >
   <frameset cols = "8%,84%,8%" frameborder="0" framespacing="0" >
</m:if>

    <frame noresize="noresize" src ="w6bg1.jsp?JB=<m:out expr='+$G(JB)' />" />
    <frame noresize="noresize" src ="w4hzgmlz.jsp?JB=<m:out expr='+$G(JB)' />&MSD=1&DLVCSR=0" />
    <frame noresize="noresize" src ="w6bg2.jsp?JB=<m:out expr='+$G(JB)' />" />
   </frameset>

</m:session>
</html>







































































