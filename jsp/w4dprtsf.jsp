<html>
<!-- --------------- W4DPRTSF.JSP ----------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<title>Many report</title>
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4DPRTSF")' />
</m:if>
<m:exec expr='D ^W3CSS D:$G(%ARG("MSD")) PUT^%W1PRM("MSD",%ARG("MSD"))' /> 
<m:exec expr='I +$G(MSD)=0 S MSD=$$GET^%W1PRM("MSD")' /> 
<m:exec expr='D PUT^%W1PRM("REM",$G(%REM,"UNKNOWN"))' />

 <frameset rows = "14%,86%" frameborder="0">

  <frame scrolling="no" src ="w4dprtsfhd.jsp?JB=<m:out expr='$G(JB)' />&COLOR=DRW" name="hd" id="idhd" />

  <frame src ="w4dprtsfrep.jsp?JB=<m:out expr='$G(JB)' />&SHOW=0" name="rep" id="idrep" />

 </frameset>

</m:session>
</html>


































