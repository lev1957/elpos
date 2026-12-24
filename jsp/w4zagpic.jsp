<html>
<!-- --------------------- W4ZAGPIC ------------------ -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>

<m:session namespace="USER">
<title>Lev On Line ZAG</title>
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG' />

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W3ORD")' />
</m:if>

<m:exec expr='D INIT^W4ZAG' />

 <frameset id="frcol" cols = "<m:out expr='$G(@$$^W4PRM@("ZAG","WDORD"),50)'/>%,<m:out expr='100-$G(@$$^W4PRM@("ZAG","WDORD"))'/>%" frameborder="0" framespacing="0" >

  <frame noresize="noresize" src ="w4zag.jsp?JB=<m:out expr='+$G(JB)' />' />&FROMDV=<m:out expr='$G(%ARG("FROMDV"))' />" name="zag" id="idzag"/>

  <frame noresize="noresize" scrolling="no" src ="w4pics.jsp?JB=<m:out expr='+$G(JB)' />" name="pics" id="idpics" />

 </frameset>
</m:session>
</html>







































































