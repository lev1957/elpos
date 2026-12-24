<html>
<title>Create & update districts content</title>
<!-- ---------------- w3azred.jsp -------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W3AZRED" D KILL^%W1PRM("NIR") I $G(%ARG("MSD")) D:$G(%ARG("MSD")) PUT^%W1PRM("MSD",%ARG("MSD"))' />
<m:if expr='+$$GET^%W1PRM("PR800")=0' >
<frameset rows = "8%,92%" frameborder="0">
</m:if>
<m:if expr='+$$GET^%W1PRM("PR800")' >
<frameset rows = "16%,84%" frameborder="0">
</m:if>
  <frame scrolling="no" src ="w3azrhd.jsp?JB=<m:out expr='$G(%ARG("JB"))' />&MSD=<m:out expr='$G(%ARG("MSD"))' />" name="hd" id="idhd" />

  <frame src ="w3azridk.jsp?JB=<m:out expr='$G(%ARG("JB"))' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&SHOW=0" name="azr" id="idazr" />

 </frameset>

</m:session>
</html>
