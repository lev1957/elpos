<html>
<head>
<title>Item's Sales Reports</title>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S EEFROM="W4DP" D ^%W1ARG' /> 
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4DP")' />
</m:if>
<m:exec expr='S EEFROM="W4DP" D ^W3CSS' /> 

<header>
<script>
<%@ include file="w1procg.jsp" %>

function ItemsSaleReport()
{
 SaveBackHref("REFBACK")
 DoJspLink("w4repscr.jsp?JB="+GetJB()+"&REPN=W4DITEMS&FIRST=1",3)
}

function MMItemsReport()
{
 SaveBack()
 DoJspLink("w4dparmm.jsp?JB="+GetJB()+"&FIRST=1",3)
}

function GroupReportPerMonth()
{
 SaveBackHref("HRFB")
 DoJspLink("w4kvzrep.jsp?JB="+GetJB()+"&FIRST=1",3)
}

function DepReportPerMonth()
{
 SaveBackHref("HRFB")
 DoJspLink("w4deprep.jsp?JB="+GetJB()+"&FIRST=1",3)
}

function ItemsSalePerHouersReport()
{
 SaveBack()
 SubMenu4("w4dpars.jsp?JB="+GetJB()+"&FIRST=1")
}

function RepTrh(it)
{
 if ( typeof it == 'undefined' ) it='0'

 SaveBackHref("HRFB")
 var to="w4reptrh.jsp?JB="+GetJB()+"&ITEMS="+it+"&FIRST=1"
 DoJspLink(to,3)
}

function ItemsSalePerWaitersReport()
{
 SaveBack()
 DoJspLink("w4dmzpr.jsp?JB="+GetJB()+"&FIRST=1",3)
}

function ItemsDeliveryReports()
{
 SaveBack()
 DoJspLink("w4dlvp.jsp?JB="+GetJB()+"&FIRST=1",3)
}

function ItemsCourierReport()
{
 SaveBack()
 DoJspLink("w4dlvp.jsp?JB="+GetJB()+"&PRPSL=1&FIRST=1",3)
}

function ItemsSalePerOrdersReport()
{
 SaveBack()
 SubMenu4("w4prhz.jsp?JB="+GetJB()+"&REPN=W4PRHZ&FIRST=1",3)
}

function ItemsSalePerCustomReport()
{
 SaveBack()
 DoJspLink("w4prhl.jsp?JB="+GetJB()+"&REPN=W4PRHL&FIRST=1",3)
}

function ItemsSalePerDepGrReport()
{
 SaveBack()
 DoJspLink("w4dpmh.jsp?JB="+GetJB()+"&FIRST=1",3)
}

function ItemsSalePerTablesReport()
{
 SaveBack()
 DoJspLink("w4dpshl.jsp?JB="+GetJB()+"&FIRST=1",3)
}

function ItemsDeletingReport()
{
 SaveBack()
 SubMenu4("w4dpbit.jsp?JB="+GetJB()+"&REPN=W4BIT&FIRST=1",3)
}

function ItemsCauseDeletingReport()
{
 SaveBack()
 SubMenu4("w4dpbits.jsp?JB="+GetJB()+"&REPN=W4BITS&FIRST=1")
}

function Item0Report()
{
 SaveBack()
 DoJspLink("w4dhnh.jsp?JB="+GetJB()+"&REP=0&FIRST=1",3)
}

function ItemsEndedReport()
{
 SaveBackHref("REFBACK")
 DoJspLink("w4repscr.jsp?JB="+GetJB()+"&REPN=W4DPRTEN&FIRST=1",3)
}

function MeatReport()
{
 SaveBack()
 DoJspLink("w4repmt.jsp?JB="+GetJB()+"&FIRST=1",3)
}

function PrtTsfReport()
{
 SaveBackHref("HRFB")
 DoJspLink("w4dprtsf.jsp?JB="+GetJB()+"&FIRST=1",3)
}

function RepEzm()
{
 SaveBack()
 DoJspLink("w4repezm.jsp?JB="+GetJB()+"&FIRST=1",3)
}

function RepRvh()
{
 SaveBack()
 DoJspLink("w4reprvh.jsp?JB="+GetJB()+"&FIRST=1",3)
}

function SaveBack()
{
 SaveBackHref("REPBACK")
}

function Back(opt)
{
 <%@ include file="w4prsmnback.jsp" %>

 <m:if expr='+$$NEWMENU^W4PRM=0'> 
 self.location.replace("w4reports.jsp?JB="+GetJB())
 return
 </m:if>

 self.location.replace("w5bo.jsp?JB="+GetJB())
}

function OnLoad()
{
 <%@ include file="w4prsmndo.jsp" %>
 //alert("ifr="+GetId("ifr"))
}
</script>
</head>

<body onLoad="OnLoad()" >
<iframe name="cwindow" id="ifr" class="ifr"></iframe>

 <m:if expr='+$$NEWMENU^W4PRM=0'>
 <m:exec expr='D ^%W1HD("ITEMS_SALES_REPORTS")' />

 <m:exec expr='D ^%W1WEBMN("DP")' />
 </m:if>

 <m:if expr='+$$NEWMENU^W4PRM'>
  <m:exec expr='D ^%W1WEBMN("DP^ITEMS_SALES_REPORTS")' />
 </m:if>

</m:session>

</body>
</html>



