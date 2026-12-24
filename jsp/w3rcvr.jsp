
<html>
<!-- --------------- W3RCVR.JSP ----------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<title>Order receive</title>
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='K MSD D ^%W1ARG' />

<m:if expr='+$G(%ARG("NOPSW"))=0'>
 <m:exec expr='I +$G(%ARG("DLVFND"))=0,$G(%ARG("NEWPAGE"))!($P($H,",",2)-$$GET^%W1PRM("PSW")>10) K JB,%ARG("JB") K %ARG("NEWPAGE")' />
</m:if>

<m:if expr='$G(%ARG("NOPSW"))'>
 <m:exec expr='D PUT^%W1PRM("PSW",1)' />
</m:if>

<m:if expr='+$G(%ARG("JB"))=0' >
  <m:setSessionId expr='$$^%W1SsID("W3RCVR")' />
</m:if>

<m:if expr='$G(%ARG("MSDR"))' >
  <m:exec expr='D COUNTRY^W3MSDRG D PUT^%W1PRM("MSDR",%ARG("MSDR")) D PUT^%W1PRM("LNG",%W1LNG)' />
</m:if>

<m:exec expr='I $L($G(%ARG("COLOR"))) D PUT^%W1PRM("COLOR",%ARG("COLOR"))' />

<%@ include file="w800.jsp" %>

<m:exec expr="D ^W3CSS" />
 <frameset rows = "<m:out expr='$S($$1024^W4WDSCR:145,1:135)' />px,73%" frameborder="0">

  <frame scrolling="no" src ="w3rcvhdr.jsp?JB=<m:out expr='$G(JB)' />&MSDR=<m:out expr='$G(MSDR)' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&MKR=<m:out expr='$G(%ARG("MKR"))' />&DLVFND=<m:out expr='$G(%ARG("DLVFND"))' />&SHOW=<m:out expr='$G(%ARG("SHOW"))' />" name="hd" id="idhd" />

  <frame src ="w3rcvord.jsp?JB=<m:out expr='$G(JB)' />&MSDR=<m:out expr='$G(MSDR)' />&MKR=<m:out expr='$G(%ARG("MKR"))' />&DLVFND=<m:out expr='$G(%ARG("DLVFND"))' />&SHOW=<m:out expr='$G(%ARG("SHOW"))' />" name="ord" id="idord" />

 </frameset>

</m:session>
</html>


































