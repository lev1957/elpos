<html>
<head>
<title>Custom Reports</title>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S EEFROM="W4WORKREP" D ^%W1ARG' /> 
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4WORKREP")' />
</m:if>
<m:exec expr='D ^W3CSS D:$$GETP^%W1PRM("MSD")=8004 PUT^%W1PRM("MSD",8005)' /> 

<header>
<script>
<%@ include file="w1procg.jsp" %>

function SaveBack()
{
 SaveBackHref("HRFW")
}

function WaitersReport()
{
 SaveBack()
 DoJspLink("w4waitersask.jsp?JB="+GetJB()+"&FIRST=1",3)
}

function ShortWatchReport()
{
 SaveBack()
 DoJspLink("w4levd.jsp?JB="+GetJB()+"&REPN=W4LEVD&REPNAME=SHORTWATCHREPORT&FIRST=1",3)
}

function WatchReportPerDates()
{
 SaveBack()
 DoJspLink("w4levd.jsp?JB="+GetJB()+"&REPN=W4LVDT&REPNAME=WATCHREPORTPERDATES&FIRST=1",3)
}

function DetailWatchReport()
{
 SaveBack()
 DoJspLink("w4levtypask.jsp?JB="+GetJB()+"&FIRST=1",3)
}

function ClkTotReport()
{
 SaveBackHref("HRFB")
 var to="w4clkt.jsp?JB="+GetJB()+"&FIRST=1"
 DoJspLink(to,3)
}

function PresentWorkersReport()
{
 var prm="PresentWorkersReport"
 var a=<m:serverExec expr='D KILL^%W1PRM("CURSORT") W 1' varName='PRM' varValue='prm' />
 SaveBackHref("REPBACK")
 DoJspLink("w4repscrto.jsp?JB="+GetJB()+"&FIRST=1&REPN=W4LEVSPR",3)
}

function OvTfkRep()
{
 SaveBackHref("HRFW")
 var to="w4ovtfk.jsp?JB="+GetJB()+"&REPNAME=OVTFKREP&FIRST=1"
 DoJspLink(to,3)
}

function Back(opt)
{
 <m:if expr='$G(%ARG("NOBACK"))'>
 return
 </m:if>
 if ( BackHref("HRFC") ) { return ; }
 if ( BackHref("HRFB") ) { return ; }
 DoJspLink("w4reports.jsp?JB="+GetJB())
}

function OnLoad()
{
 <%@ include file="w4prsmndo.jsp" %>
 SaveBackHref("REPBACK")
}

</script>
</head>

<body onLoad="OnLoad()" >
 <m:if expr='+$$NEWMENU^W4PRM=0'>
 <m:exec expr='D ^%W1HD("WORKERSREPORTS") ' />

  <m:if expr='$$MMCC^W4PRM'>
   <m:exec expr='D ^%W1WEBMN("WORKCC")' />
  </m:if>

  <m:if expr='+$$MMCC^W4PRM=0'>
   <m:exec expr='D ^%W1WEBMN("WORKER")' />
  </m:if>
 </m:if>

 <m:if expr='+$$NEWMENU^W4PRM'>
  <m:exec expr='D ^%W1WEBMN("WORKER^WORKERSREPORTS")' />
 </m:if>

</m:session>
</body>
</html>


