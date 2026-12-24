<html>
<!-- ---------------- w3lksded.jsp -------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:if expr='$G(%ARG("FIRST"))' >
  <m:exec expr='D GL^W3LKHSRV K @GL' />
</m:if>

<m:exec expr='I $G(%ARG("MSD")) D PUT^%W1PRM("MSD",%ARG("MSD"))' />

<m:if expr='($$^W4TABLET=2)=0' >
<frameset rows = "14%,86%" frameborder="0">
</m:if>
<m:if expr='$$^W4TABLET=2' >
<frameset rows = "18%,82%" frameborder="0">
</m:if>

  <frame scrolling="no" src ="w3lkshd.jsp?JB=<m:out expr='$G(%ARG("JB"))' />&MSD=<m:out expr='$G(%ARG("MSD"))' />" name="hd" id="idhd" />

  <frame src ="w3lkhsrv.jsp?JB=<m:out expr='$G(%ARG("JB"))' />&MSD=<m:out expr='$G(%ARG("MSD"))' />" name="bd" id="idbd" />

 </frameset>

</m:session>
</html>



