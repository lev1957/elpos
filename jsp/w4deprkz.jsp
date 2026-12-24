
<html>
<!-- --------------- W4DEPRKZ.JSP ----------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<title>Work programm</title>
<%@ include file="w1jbarg.jsp" %>
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4DEPRKZ")' />
</m:if>
<m:exec expr='D ^%W1ARG D PUT^%W1PRM("REPNAME","DEPPERDATESREPORT")' />

 <frameset rows = "20%,80%" frameborder="0">

  <frame scrolling="no" src ="w4deprkzhd.jsp?JB=<m:out expr='$G(JB)' />&NOSORT=1&COLOR=DRW&SHOW=<m:out expr='+$G(%ARG("SHOW"))' />" name="hd" id="idhd" />

  <frame src ="w4deprkzrep.jsp?JB=<m:out expr='$G(JB)' />&NOSORT=1&SHOW=0" name="rep" id="idrep" />

 </frameset>

</m:session>
</html>


































