
<html>
<!-- --------------- W4HSV.JSP ----------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<title>Many report</title>
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W4HSV" D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4HSV")' />
</m:if>
<m:exec expr='S EEFROM="W4HSV" D ^W3CSS D:$G(%ARG("MSD")) PUT^%W1PRM("MSD",%ARG("MSD"))' /> 
<m:exec expr='S EEFROM="W4HSV" I +$G(MSD)=0 S MSD=$$GET^%W1PRM("MSD")' /> 
<m:exec expr='S EEFROM="W4HSV" D PUT^%W1PRM("REM",$G(%REM,"UNKNOWN"))' />

<%@ include file="w800.jsp" %>

 <frameset rows = "14%,86%" frameborder="0">

  <frame scrolling="no" src ="w4hsvhd.jsp?JB=<m:out expr='$G(JB)' />&COLOR=DRW&REG=<m:out expr='$G(%ARG("REG"))' />" name="hd" id="idhd" />
<m:if expr='($G(%ARG("REG"))=1)=0'>
  <frame src ="w4hsvreport.jsp?JB=<m:out expr='$G(JB)' />&SHOW=0" name="rep" id="idrep" />
</m:if>

<m:if expr='$G(%ARG("REG"))=1'>
  <frame src ="w4hsvlrep.jsp?JB=<m:out expr='$G(JB)' />" name="rep" id="idrep" />
</m:if>

 </frameset>

</m:session>
</html>


































