
<html>
<!-- --------------- W3SND.JSP ----------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<title>Order sending protocol</title>
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='K JB' />
<m:setSessionId expr='$$^%W1SsID("W3RCV")' />

<m:exec expr="D ^W3CSS,^%W1ARG" />

 <frameset rows = "18%,82%" frameborder="0">

  <frame scrolling="no" src ="w3sndhd.jsp?JB=<m:out expr='$G(JB)' />&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MSD=<m:out expr='$G(%ARG("MSD"))' />" name="hd" id="idhd" />

  <frame src ="w3sndord.jsp?JB=<m:out expr='$G(JB)' />&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MSD=<m:out expr='$G(%ARG("MSD"))' />" name="ord" id="idord" />

 </frameset>

</m:session>
</html>


































