
<html>
<!-- --------------- W3FDB.JSP ----------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<title>Order receive</title>
<%@ include file="w1jbarg.jsp" %>
<m:exec expr="D ^%W1ARG" />
<m:if expr='+$G(%ARG("JB"))=0' >
  <m:setSessionId expr='$$^%W1SsID("W3RCV")' />
</m:if>

<%@ include file="w800.jsp" %>

<m:exec expr="D ^W3CSS" />


 <m:if expr='$$GET^%W1PRM("PR800")' >
 <frameset rows = "20%,80%" frameborder="0">
 </m:if>
 <m:if expr='+$$GET^%W1PRM("PR800")=0' >
 <frameset rows = "18%,82%" frameborder="0">
 </m:if>

  <frame scrolling="no" src ="w3fdbhd.jsp?JB=<m:out expr='$G(JB)' />&MSD=<m:out expr='$G(MSD)' />&MSDR=<m:out expr='$G(MSDR)' />" name="hd" id="idhd" />

  <frame src ="w3fdbbd.jsp?JB=<m:out expr='$G(JB)' />&MSD=<m:out expr='$G(MSD)' />&MSDR=<m:out expr='$G(MSDR)' />" name="bd" id="idbd" />

 </frameset>

</m:session>
</html>


































