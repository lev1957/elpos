
<html>
<!-- --------------- W4DLVLK.JSP ----------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<title>Items per waiters sale report</title>
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4DLVLK")' />
</m:if>
<m:exec expr='S %REPN=$G(%ARG("REPN")) D ^W3CSS,INIT^%W1PC D:$G(%ARG("MSD")) PUT^%W1PRM("MSD",%ARG("MSD"))' /> 
<m:exec expr='I +$G(MSD)=0 S MSD=$$GET^%W1PRM("MSD")' /> 
<m:exec expr='D KILL^%W1PRM("REPDAYS") D PUT^%W1PRM("REM",$G(%REM,"UNKNOWN")),PUT^%W1PRM("KINDDAT",$G(%ARG("KINDDAT")))' />

<head>
<script>
<%@ include file="w1procg.jsp" %>

function Back(opt)
{
<%@ include file="w4prsmnback.jsp" %>
 //alert("Back") 
 if ( BackHref("REPBACK") ) return
 self.location.replace("w4dlvreports.jsp?JB="+GetJB())
}

function OnLoad()
{
<%@ include file="w4prsmndo.jsp" %>
}
</script>
</head>

<body onLoad="OnLoad()">
    <m:if expr='+$$NEWMENU^W4PRM=0'>
     <m:exec expr='D ^%L1WEBHD($$HEAD^W4DLVLK,"","hd1")' /> 
    </m:if>
    <m:exec expr='S %REPN=$G(%ARG("REPN")) S @$$^%W1GLPRM("REPN")=%REPN' />
    <m:exec expr='D ^W4DLVLK' /> 

    <m:exec expr='N NEWMENU S NEWMENU=1 D QUERYMN^%W1PC' /> <!-- QUERIES LIST -->

</body>
</m:session>
</html>


































