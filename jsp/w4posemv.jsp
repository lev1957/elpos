<html>
<title>POS - EMV Table</title>
<!-- ---------------- w4posemv.jsp -------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W3KVSDED" I $G(%ARG("MSD")) D PUT^%W1PRM("MSD",%ARG("MSD"))' />
<frameset rows = "10%,90%" frameborder="0">
  <frame scrolling="no" src ="w4posemvhd.jsp?JB=<m:out expr='$G(%ARG("JB"))' />&MSD=<m:out expr='$G(%ARG("MSD"))' />" name="hd" id="idhd" />

  <frame src ="w4posemvidk.jsp?JB=<m:out expr='$G(%ARG("JB"))' />&MSD=<m:out expr='$G(%ARG("MSD"))' />" name="bd" id="idbd" />

 </frameset>

</m:session>
</html>
