<html>
<title>Create & update sub-groups of items</title>
<!-- ---------------- w4tatsug.jsp -------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='I $G(%ARG("MSD")) D:$G(%ARG("MSD")) PUT^%W1PRM("MSD",%ARG("MSD"))' />

<frameset rows = "8%,92%" frameborder="0">
  <frame scrolling="no" src ="w4tatsughd.jsp?JB=<m:out expr='$G(%ARG("JB"))' />" name="hd" id="idhd" />

  <frame src ="w4tatsugidk.jsp?JB=<m:out expr='$G(%ARG("JB"))' />&SHOW=0" name="bd" id="idbd" />

 </frameset>

</m:session>
</html>
