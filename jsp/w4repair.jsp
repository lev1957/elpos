<html>
<title>Create & update table</title>
<!-- ---------------- w4repair.jsp -------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<m:exec expr='D ^%W1ARG' />
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='K @$$^W4MAIN("TMPARG") M @$$^W4MAIN("TMPARG")=%ARG' />
<m:exec expr='I $G(%ARG("MSD")) D PUT^%W1PRM("MSD",%ARG("MSD"))' />

<m:if expr='+$$GET^%W1PRM("PR800")=0' >
<frameset rows = "8%,92%" frameborder="0">
</m:if>
<m:if expr='+$$GET^%W1PRM("PR800")' >
<frameset rows = "13%,87%" frameborder="0">
</m:if>

  <frame scrolling="no" src ="w4repairhd.jsp?JB=<m:out expr='+$G(JB)' />&OVED=<m:out expr='$G(%ARG("OVED"))' />&MEDAT=<m:out expr='$G(%ARG("MEDAT"))' />&ADDAT=<m:out expr='$G(%ARG("ADDAT"))' />&WHO=<m:out expr='$G(%ARG("WHO"))' />" name="hd" id="idhd" />

  <frame src ="w4repairidk.jsp?JB=<m:out expr='+$G(JB)' />&OVED=<m:out expr='$G(%ARG("OVED"))' />&MEDAT=<m:out expr='$G(%ARG("MEDAT"))' />&ADDAT=<m:out expr='$G(%ARG("ADDAT"))' />" name="bd" id="idbd" />

 </frameset>

</m:session>
</html>


