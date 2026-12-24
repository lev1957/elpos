
<html>
<!-- --------------- W3RCV.JSP ----------- -->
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


<m:if expr='$$NOCODE^W3ORDLS' >
 <m:if expr='$$GET^%W1PRM("PR800")' >
 <frameset rows = "15%,85%" frameborder="0">
 </m:if>
 <m:if expr='+$$GET^%W1PRM("PR800")=0' >
 <frameset rows = "15%,85%" frameborder="0">
 </m:if>
</m:if>

<m:if expr='$$NOCODE^W3ORDLS=0' >
 <m:if expr='+$$GET^%W1PRM("PR800")' >
 <frameset rows = "110px,80%" frameborder="0">
 </m:if>
 <m:if expr='+$$GET^%W1PRM("PR800")=0' >
 <frameset rows = "110px,80%" frameborder="0">
 </m:if>
</m:if>


  <frame scrolling="no" src ="w3rcvhd.jsp?JB=<m:out expr='$G(JB)' />&MSD=<m:out expr='$G(MSD)' />&CODE=<m:out expr='$G(CODE)' />&SUGT=<m:out expr='$G(%ARG("SUGT"))' />" name="hd" id="idhd" />

  <frame src ="w3rcvord.jsp?JB=<m:out expr='$G(JB)' />&MSD=<m:out expr='$G(MSD)' />&CODE=<m:out expr='$G(CODE)' />" name="ord" id="idord" />

 </frameset>

</m:session>
</html>


































