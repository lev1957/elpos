
<html>
<!-- --------------- W4REPSCRTO.JSP ----------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>
<title><m:out expr='$$REPNAME^W4REPSCR($G(%ARG("REPN")))' /></title>
<m:exec expr='D ^%W1ARG,^W4CSS D PUT^%W1PRM("REM",$G(%REM,"UNKNOWN")) K ^[$$^W3MAIN]TMPSCR(JB) M ^[$$^W3MAIN]TMPSCR(JB,"ARG")=%ARG' />

<%@ include file="w800.jsp" %>

 <frameset rows = "<m:out expr='$$^W4KF(80)' />px,88%" frameborder="0">

  <frame scrolling="no" src ="w4repscrhd.jsp?JB=<m:out expr='$G(JB)' />&REPN=<m:out expr='$G(%ARG("REPN"))' />&WAIT=1" name="hd" id="idhd" />

  <frame src ="w4repscrbd.jsp?JB=<m:out expr='$G(JB)' />&SHOW=0.5&REPN=<m:out expr='$G(%ARG("REPN"))' />&MIN=<m:out expr='$G(%ARG("MIN"))'/>" name="rep" id="idrep" />

 </frameset>

</m:session>
</html>


































