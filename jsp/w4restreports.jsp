
<html>
<!--  ----------- w4restreports.jsp ------------- -->      
<head>
<title>Tables</title>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S EEFROM="W4RESTREPORTS" D ^%W1ARG' /> 

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4RESTREPORTS")' />
</m:if>

<m:exec expr='D ^W3CSS' /> 
<m:exec expr='I +$G(MSD)=0 S MSD=$$GET^%W1PRM("MSD")' /> 
<m:exec expr='D KILL^%W1PRM("REPDAYS") I $G(%ARG("MSD")) D PUT^%W1PRM("MSD",%ARG("MSD"))' /> 

<script>

<%@ include file="w1procg.jsp" %>

var noIfrHide

function RestOrdersReport()
{
 SaveBackHref("REPBACK")
 SubMenu4("w4rep.jsp?JB="+GetJB()+"&REPN=HZHM&PROG=W4HZHC&FIRST=1")
}

function RestPaymReport()
{
 SaveBackHref("REPBACK")
 SubMenu4("w4rep.jsp?JB="+GetJB()+"&REPN=DPAYM&PROG=W4DPAYM&FIRST=1")
}

function GiftReport()
{
 SaveBackHref("REPBACK")
 DoJspLink("w4reptl.jsp?JB="+GetJB()+"&REPN=W4REPTL&FIRST=1",4)
}

function Back(opt)
{
 <%@ include file="w4prsmnback.jsp" %>
 DoJspLink("w4reports.jsp?JB="+GetJB())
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
 <m:exec expr='D ^%W1HD("RESTREPORTS")' />

 <m:exec expr='D ^%W1WEBMN("RESTREPORTS")' />
 </m:if>

 <m:if expr='+$$NEWMENU^W4PRM'>
  <m:exec expr='D ^%W1WEBMN("RESTREPORTS^RESTREPORTS")' />
 </m:if>

</m:session>

</body> 
</html>


















































































