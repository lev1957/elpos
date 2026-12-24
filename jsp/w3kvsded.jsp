<html>
<title>Group's order</title>
<!-- ---------------- w3kvsded.jsp -------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W3KVSDED" I $G(%ARG("MSD")) D PUT^%W1PRM("MSD",%ARG("MSD"))' />
<m:if expr='+$$GET^%W1PRM("PR800")=0' >
<frameset rows = "9%,91%" frameborder="0">
</m:if>
<m:if expr='+$$GET^%W1PRM("PR800")' >
<frameset rows = "13%,87%" frameborder="0">
</m:if>
  <frame scrolling="no" src ="w3kvsdhd.jsp?JB=<m:out expr='$G(%ARG("JB"))' />&MSD=<m:out expr='$G(%ARG("MSD"))' />" name="hd" id="idhd" />

  <frame src ="w3kvsdk.jsp?JB=<m:out expr='$G(%ARG("JB"))' />&MSD=<m:out expr='$G(%ARG("MSD"))' />" name="kvz" id="idkvz" />

 </frameset>

</m:session>
</html>
