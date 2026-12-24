
<html>
<!-- --------------- W3RCV.JSP ----------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<title>Order receive</title>
<%@ include file="w1jbarg.jsp" %>
<m:exec expr="D ^%W1ARG" />
<m:if expr="'$D(JB)" >
  <m:setSessionId expr='$$^%W1SsID("W3RCV")' />
</m:if>

<m:exec expr="D ^W3CSS" />

<m:if expr='$G(MSD)' > 
 <m:exec expr='D PUT^%W1PRM("MSD",MSD)' />
</m:if>

<frameset rows = "17%,83%">

  <frame src ="w3rcvhd1.jsp?JB=<m:out expr='$G(JB)' />&MSD=<m:out expr='MSD' />&CODE=<m:out expr='$G(CODE)' />" name="hd" id="idhd" />

  <frame src ="w3rcvord.jsp?JB=<m:out expr='$G(JB)' />" name="ord" id="idord" />

 </frameset>

</m:session>
</html>


































