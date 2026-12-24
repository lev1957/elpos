
<html>
<!-- --------------- W4TMPREP.JSP ----------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<title>Waiters report</title>
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W4CSS D PUT^%W1PRM("REM",$G(%REM,"UNKNOWN"))' />

<%@ include file="w800.jsp" %>

 <frameset rows = "12%,88%" frameborder="0">

  <frame scrolling="no" src ="w4tmprephd.jsp?JB=<m:out expr='$G(JB)' />" name="hd" id="idhd" />

  <frame src ="w4tmprepbd.jsp?JB=<m:out expr='$G(JB)' />&SHOW=0" name="rep" id="idrep" />

 </frameset>

</m:session>
</html>


































