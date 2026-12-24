
<html>
<!--  ----------- w4delrep.jsp ------------- -->      
<head>
<title>Queries And Reports</title>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S EEFROM="W4DELREP" D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4DELREP")' />
</m:if>
<m:exec expr='S EEFROM="W4DELREP" D ^W3CSS D:$G(%ARG("MSD")) PUT^%W1PRM("MSD",%ARG("MSD"))' /> 
<m:exec expr='S EEFROM="W4DELREP" I +$G(MSD)=0 S MSD=$$GET^%W1PRM("MSD")' /> 

<script>

<%@ include file="w1procg.jsp" %>


function ShowDel()
{
 SaveBack()
 DoJspLink("w4dhnh.jsp?JB="+GetJB()+"&REP=B&FIRST=1",3)
}

function ItemsDeletingReport()
{
 SaveBack()
 SubMenu4("w4dpbit.jsp?JB="+GetJB()+"&REPN=W4BIT&FIRST=1",3)
}

function ItemsCauseDeletingReport()
{
 SaveBack()
 SubMenu4("w4dpbits.jsp?JB="+GetJB()+"&REPN=W4BITS&FIRST=1",3)
}

function CashDeletingReport()
{
 SaveBack()
 SubMenu4("w4mzbit.jsp?JB="+GetJB()+"&REPN=W4MZBIT&FIRST=1",3)
}

function ZOpnDelRep()
{
 SaveBackHref("HRFB")
 DoJspLink("w4zopndelrep.jsp?JB="+GetJB()+"&FIRST=1",3)
}

function SaveBack()
{
 SaveBackHref("REPBACK")
}

function Exit()
{
 BackHref("HRFB")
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
 <m:exec expr='D ^%W1HD("DELETINGREPORTS")' />

 <m:exec expr='D ^%W1WEBMN("DELREP")' />
 </m:if>

 <m:if expr='+$$NEWMENU^W4PRM'> 
  <m:exec expr='D ^%W1WEBMN("DELREP^DELETINGREPORTS")' />
 </m:if>

</m:session>

</body> 
</html>


















































































