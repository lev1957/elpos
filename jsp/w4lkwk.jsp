
<html>
<title>Create & update customer list once week order</title>
<!-- ---------------- w4lkwk.jsp -------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4")' />
</m:if>

<m:exec expr='D ^%W1ARG' />

<m:exec expr='I $G(%ARG("MSD")) D:$G(%ARG("MSD")) PUT^%W1PRM("MSD",%ARG("MSD"))' />

<frameset rows = "8%,92%" frameborder="0">
  <frame scrolling="no" src ="w4lkwkhd.jsp?JB=<m:out expr='JB' />" name="hd" id="idhd" />

  <frame src ="w4lkwkidk.jsp?JB=<m:out expr='JB' />&CREATE=<m:out expr='+$G(%ARG("CREATE"))' />" name="idk" id="ididk" />

 </frameset>

</m:session>
</html>
