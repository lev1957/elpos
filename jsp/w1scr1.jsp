
<html>
<!-- --------------- W1SCR1.JSP ----------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<title>Scree Editor</title>
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W4CSS D PUT^%W1PRM("REM",$G(%REM,"UNKNOWN"))' />

<%@ include file="w800.jsp" %>

 <frameset rows = "8%,92%" frameborder="0">

  <frame scrolling="no" src ="w1scr1hd.jsp?JB=<m:out expr='$G(JB)' />&SCR=<m:out expr='$G(%ARG("SCR"))' />" name="hd" id="idhd" />

  <frame src ="w1scr1ed.jsp?JB=<m:out expr='$G(JB)' />&SCR=<m:out expr='$G(%ARG("SCR"))' />&SHOW=0" name="ed" id="ided" />

 </frameset>

</m:session>
</html>


































