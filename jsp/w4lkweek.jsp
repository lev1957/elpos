
<html>
<title>Customer table once week order</title>
<!-- ---------------- w4lkweek.jsp -------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4")' />
</m:if>

<m:exec expr='D ^%W1ARG' />

<m:exec expr='I $G(%ARG("MSD")) D:$G(%ARG("MSD")) PUT^%W1PRM("MSD",%ARG("MSD"))' />

<frameset rows = "8%,92%" frameborder="0">
  <frame scrolling="no" src ="w4lkweekhd.jsp?JB=<m:out expr='JB' />" name="hd" id="idhd" />

  <frame src ="w4lkweekidk.jsp?JB=<m:out expr='JB' />&SHOW=0" name="idk" id="ididk" />

 </frameset>

</m:session>
</html>
