<html>
<!-- --------------- W4ZICPROT.JSP ----------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<title>Refunds Protokol</title>
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4ZICPROT")' />
</m:if>
<m:exec expr='D ^W3CSS D:$G(%ARG("MSD")) PUT^%W1PRM("MSD",%ARG("MSD"))' /> 
<m:exec expr='I +$G(MSD)=0 S MSD=$$GETP^%W1PRM("MSD")' /> 

 <frameset rows = "14%,86%" frameborder="0">

  <frame scrolling="no" src ="w4prothd.jsp?JB=<m:out expr='$G(JB)' />&BODY=w4zicpr&GLPROT=<m:out expr='$G(%ARG("GLPROT"))'/>&NMPROT=<m:out expr='$G(%ARG("NMPROT"))'/> &FIRST=<m:out expr='$G(%ARG("FIRST"))' />" name="hd" id="idhd" />

  <frame src ="w4zicpr.jsp?JB=<m:out expr='$G(JB)' />&GLPROT=<m:out expr='$G(%ARG("GLPROT"))' />&NMPROT=<m:out expr='$G(%ARG("NMPROT"))' />&SHOW=0" name="rep" id="idrep" />

 </frameset>

</m:session>
</html>


































