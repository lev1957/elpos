
<html>
<!--  ----------- w4csrreports.jsp ------------- -->      
<head>
<title>Queries And Reports</title>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4REPORTS")' />
</m:if>
<m:exec expr='D ^W3CSS D:$G(%ARG("MSD")) PUT^%W1PRM("MSD",%ARG("MSD"))' /> 
<m:exec expr='D CLEAR^W4TELREP I +$G(MSD)=0 S MSD=$$GET^%W1PRM("MSD")' /> 

<script>

<%@ include file="w1procg.jsp" %>

function Report(PRM,NAME)
{
 //alert("w4csrreports.PRM="+PRM)
 SaveBack()
 Do("w4csrrep.jsp?JB="+GetJB()+"&PRM="+PRM+"&NAMEREP="+NAME+"&FIRST=1")
}

function Do(to)
{
 DoJspLink(to,3)
}

function SaveBack()
{
 SaveBackHref("HRFB")
}

function Exit()
{
 BackHref("HRFB")
}

function OnLoad()
{
<%@ include file="w4prsmndo.jsp" %>
}

function OnUnload()
{
 var prm="w4csrreports.OnUnload"
 var a=<m:serverExec expr='D CLEAR^W4TELREP W 1' varName='PRM' varValue='prm' />
}


</script>

</head>

<body class="bodybg" onLoad="OnLoad()" onUnload="OnUnload()" >

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

 <m:if expr='+$$NEWMENU^W4PRM=0'>
 <m:exec expr='D ^%W1HD("NARROWPRINTREPORTS")' />

 <m:exec expr='D ^%W1WEBMN("TELMENU")' />
 </m:if>

 <m:if expr='+$$NEWMENU^W4PRM'>
  <m:exec expr='D ^%W1WEBMN("TELMENU^NARROWPRINTREPORTS")' />
 </m:if>

</m:session>

</body> 
</html>


















































































