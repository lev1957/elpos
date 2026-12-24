<html>
<title> Yehidot for magashim </title>
<!-- ---------------- w4kfm.jsp -------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4")' />
</m:if>


<m:exec expr='I $G(%ARG("MSD")) D PUT^%W1PRM("MSD",%ARG("MSD"))' />

<frameset rows = "10%,90%" frameborder="0">

  <frame scrolling="no" src ="w4kfmhd.jsp?JB=<m:out expr='+$G(JB)' />&GLOB=<m:out expr='$G(%ARG("GLOB"))'/>" name="hd" id="idhd" />

  <frame src ="w4kfmidk.jsp?JB=<m:out expr='+$G(JB)' />&GLOB=<m:out expr='$G(%ARG("GLOB"))' />" name="prt" id="idprt" />

 </frameset>

</m:session>
</html>



