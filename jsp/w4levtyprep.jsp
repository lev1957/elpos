
<html>
<!-- --------------- W4LEVTYPREP.JSP ----------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<title>Waiters report</title>
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W4CSS K @$$^W4MAIN("S111") D PUT^%W1PRM("REM",$G(%REM,"UNKNOWN")),PUT^%W1PRM("CSRPRINT","W4LEVCSR") D KILL^%W1PRM("CURSHOW"),KILL^%W1PRM("HRCLOCK"),KILL^%W1PRM("INPCMNT")' />

<%@ include file="w800.jsp" %>

 <frameset rows = "90px,85%" frameborder="0">

  <frame scrolling="no" src ="w4levtyphd.jsp?JB=<m:out expr='$G(JB)' />&WAIT=1" name="hd" id="idhd" />

  <frame src ="w4levtypreport.jsp?JB=<m:out expr='$G(JB)' />&SHOW=0" name="rep" id="idrep" />

 </frameset>

</m:session>
</html>


































