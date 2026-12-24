
<html>
<!--  ----------- w4graph.jsp ------------- -->      
<head>
<title>Diagramms</title>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4REPORTS")' />
</m:if>
<m:exec expr='D ^W3CSS D:$G(%ARG("MSD")) PUT^%W1PRM("MSD",%ARG("MSD"))' /> 
<m:exec expr='I +$G(MSD)=0 S MSD=$$GET^%W1PRM("MSD")' /> 

<script>

<%@ include file="w1procg.jsp" %>

function MonthProfitGraph()
{
  SaveBackHref("HRFB")
  var to="w4graphmp.jsp?JB="+GetJB()+"&FIRST=1"
  DoJspLink(to)
}

function MonthGraphComparison()
{
  SaveBackHref("HRFB")
  var to="w4graphms.jsp?JB="+GetJB()+"&FIRST=1"
  DoJspLink(to)
}

function YearProfitGraph()
{
  SaveBackHref("HRFB")
  var to="w4graphyp.jsp?JB="+GetJB()+"&FIRST=1"
  DoJspLink(to)
}

function YearsProfitGraph()
{
  SaveBackHref("HRFB")
  var to="w4graphyy.jsp?JB="+GetJB()+"&FIRST=1"
  DoJspLink(to)
}

function YearComparisonGraph()
{
  SaveBackHref("HRFB")
  var to="w4graphys.jsp?JB="+GetJB()+"&FIRST=1"
  DoJspLink(to)
}

function YearProfitDepsGraph()
{
  SaveBackHref("HRFB")
  var to="w4deprep.jsp?JB="+GetJB()+"&FIRST=1"
  DoJspLink(to)
}

function YearProfitGroupsGraph()
{
  SaveBackHref("HRFB")
  var to="w4kvzrep.jsp?JB="+GetJB()+"&FIRST=1"
  DoJspLink(to)
}

function Back()
{
 if ( BackHref("HRFM") ) return
 DoJspLink("w4bo.jsp?JB="+GetJB())
}

function OnLoad()
{
<%@ include file="w4prsmndo.jsp" %>
}
</script>

</head>

<body class="bodybg" onLoad="OnLoad()" >

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

 <m:if expr='+$$NEWMENU^W4PRM=0'>
  <m:exec expr='D ^%W1HD("CHARTS")' />
  <m:exec expr='D ^%W1WEBMN("GRAPH")' />
 </m:if>

 <m:if expr='+$$NEWMENU^W4PRM'>
  <m:exec expr='D ^%W1WEBMN("GRAPH^CHARTS\")' />
 </m:if>

</m:session>

</body> 
</html>


















































































