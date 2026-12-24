
<html>
<!-- --------------- W1JS1.JSP ----------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<title>Programm Editor</title>
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W4CSS D PUT^%W1PRM("REM",$G(%REM,"UNKNOWN"))' />

<%@ include file="w800.jsp" %>

 <frameset rows = "7%,93%" frameborder="0">

  <frame scrolling="no" src ="w1js1hd.jsp?JB=<m:out expr='$G(JB)' />&PROG=<m:out expr='$G(%ARG("PROG"))' />" name="hd" id="idhd" />

  <frame src ="w1js1ed.jsp?JB=<m:out expr='$G(JB)' />&PROG=<m:out expr='$G(%ARG("PROG"))' />&SHOW=0" name="ed" id="ided" />

 </frameset>

</m:session>
</html>


































