<html>
<!-- --------------------- W4HZAI.JSP ------------------ -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<%@ include file="w800.jsp" %>
 <m:if expr='$$^%W1DIR="RTL"'>
   <m:if expr='+$$^W4SMALL=0' >
    <frameset cols = "58%,42%" frameborder="0" framespacing="1" >
   </m:if>
   <m:if expr='+$$^W4SMALL=1' >
    <frameset cols = "52%,48%" frameborder="0" framespacing="1" >
   </m:if>
      <frame noresize="noresize" src ="w4hztsf.jsp?JB=<m:out expr='$G(JB)' />&TXT=<m:out expr='$$CLWEB^%L1FRM($G(%ARG("TXT2")))' />&AIP=1&SHOW=<m:out expr='$S($G(%ARG("FIRST")):0,1:1)'/>&FIRST=<m:out expr='$G(%ARG("FIRST"))' />" name="tfr" id="idtfr" />
      <frame noresize="noresize" scrolling="no" src ="w4hztsf.jsp?JB=<m:out expr='$G(JB)' />&TXT=<m:out expr='$$^W4CLWTXT($G(%ARG("TXT1")))' />&AIG=1&FIRST=<m:out expr='$G(%ARG("FIRST"))' />" name="aig" id="idaig"/>
    </frameset>
 </m:if> <!-- RTL -->

 <m:if expr='$$^%W1DIR="LTR"'>
  <m:if expr='+$$^W4SMALL=0' >
    <frameset cols = "42%,58%" frameborder="0" framespacing="1" >
  </m:if>
  <m:if expr='+$$^W4SMALL=1' >
    <frameset cols = "48%,52%" frameborder="0" framespacing="1" >
  </m:if>
      <frame noresize="noresize" scrolling="no" src ="w4hztsf.jsp?JB=<m:out expr='$G(JB)' />&TXT=<m:out expr='$$^W4CLWTXT($G(%ARG("TXT1")))' />&AIG=1&FIRST=<m:out expr='$G(%ARG("FIRST"))' />" name="aig" id="idaig"/>
      <frame noresize="noresize" src ="w4hztsf.jsp?JB=<m:out expr='$G(JB)' />&TXT=<m:out expr='$$^W4CLWTXT($G(%ARG("TXT2")))' />&AIP=1&SHOW=<m:out expr='$S($G(%ARG("FIRST")):0,1:1)'/>&FIRST=<m:out expr='$G(%ARG("FIRST"))' />" name="tfr" id="idtfr" />
    </frameset>
  </m:if> <!-- LTR -->

</m:session>
</html>







































































