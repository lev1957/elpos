<html>
<!-- --------------------- W4CARD ------------------ -->
<!--
 VP - VID CARD
 VZ - VID ZAPR
 ^W4CARD(VP,VZ) -> ^TMPZ ( CREATE^W4CARD(VP,VZ) )

 w4cardkb.jsp?VP=...&VZ=...

 w4cardvw.jsp -> ^W4CARDVW -> VW(VP,VZ)
 
-->

<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W4CARD" D ^%W1ARG D KILL^%W1PRM("HD")' />

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W3ORD")' />
</m:if>

<m:exec expr='S EEFROM="W4CARD" D INIT^W4CARDKB' />

 <frame scrolling="no" noresize="noresize" src ="w4payhd.jsp?JB=<m:out expr='$G(JB)' />&FIRST=<m:out expr='$G(%ARG("FIRST"))' />"  name="hd" id="idhd" />


  <m:if expr='$$^%W1DIR="RTL"' >
   <frameset cols = "76%, 24%" frameborder="0" >
      <frame noresize="noresize" src ="w4cardvw.jsp?JB=<m:out expr='$G(JB)' />&VP=<m:out expr='%ARG("VP")' />&VZ=<m:out expr='$G(%ARG("VZ"))' />&PRMC=<m:out expr='$G(%ARG("PRMC"))' />&HD=<m:out expr='$G(%ARG("HD"))'/>&MSG=<m:out expr='$G(%ARG("MSG"))' />" name="vw" />
      <frame noresize="noresize" src ="w4cardkb.jsp?JB=<m:out expr='$G(JB)' />&VP=<m:out expr='%ARG("VP")' />&VZ=<m:out expr='$G(%ARG("VZ"))' />&PRMC=<m:out expr='$G(%ARG("PRMC"))' />&HD=<m:out expr='$G(%ARG("HD"))'/>" name="fn" />
   </frameset>
  </m:if>

  <m:if expr='$$^%W1DIR="LTR"' >
   <frameset cols = "24%, 76%" frameborder="0" >
      <frame noresize="noresize" src ="w4cardkb.jsp?JB=<m:out expr='$G(JB)' />&VP=<m:out expr='%ARG("VP")' />&VZ=<m:out expr='$G(%ARG("VZ"))' />&PRMC=<m:out expr='$G(%ARG("PRMC"))' />&LKH=<m:out expr='$G(%ARG("LKH"))' />&HD=<m:out expr='$G(%ARG("HD"))' />" name="fn" />
      <frame noresize="noresize" src ="w4cardvw.jsp?JB=<m:out expr='$G(JB)' />&VP=<m:out expr='%ARG("VP")' />&VZ=<m:out expr='$G(%ARG("VZ"))' />&PRMC=<m:out expr='$G(%ARG("PRMC"))' />&HD=<m:out expr='$G(%ARG("HD"))'/>&MSG=<m:out expr='$G(%ARG("MSG"))' />" name="vw" />
   </frameset>
  </m:if>

 </frameset>
</m:session>
</html>







































































