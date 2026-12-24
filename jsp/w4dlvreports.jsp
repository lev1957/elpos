
<html>
<!--  ----------- w4dlvreports.jsp ------------- -->      
<head>
<title>Tables</title>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG D KILL^%W1PRM("KINDDAT")' /> 

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4DLVREPORTS")' />
</m:if>

<m:exec expr='S EEFROM="W4DLVREPORTS" D ^W3CSS D PUT^%W1PRM("DLVREP",1)' /> 
<m:exec expr='S EEFROM="W4DLVREPORTS" I +$G(MSD)=0 S MSD=$$GET^%W1PRM("MSD")' /> 
<m:exec expr='S EEFROM="W4DLVREPORTS" I $G(%ARG("MSD")) D PUT^%W1PRM("MSD",%ARG("MSD"))' /> 

<script>

<%@ include file="w1procg.jsp" %>

var noIfrHide

function DlvOrdersReport()
{
 SaveBackHref("REPBACK")
 var repn="HZH" 
 <m:if expr='$$PAPJ^W4PRM'>
 repn="HZH1"
 </m:if>
 SubMenu4("w4rep.jsp?JB="+GetJB()+"&REPN="+repn+"&PROG=W4HZHC&FIRST=1")
}

function DlvPaymReport()
{
 SaveBackHref("REPBACK")
 SubMenu4("w4rep.jsp?JB="+GetJB()+"&REPN=DPAYD&PROG=W4DPAYD&FIRST=1")
}

function MzmReport()
{
 SaveBackHref("REPBACK")
 var to="w4rep.jsp?JB="+GetJB()+"&REPN=W4DMZM&PROG=W4DMZM&FIRST=1"

 SubMenu4(to)
}

function DlvQnOrdersReport()
{
 var hrf=HrefWithoutFirst(self)
 SaveBackHref("REPBACK")
 SaveBackHref("HRFREP")

 var rep="HZHQ"
 var prog="W4HZHC"
 <m:if expr='$$SF^W4PRM'>
  rep="HZHQ1"
  prog="W4HZHC1"
 </m:if>
 SubMenu4("w4rep.jsp?JB="+GetJB()+"&REPN="+rep+"&PROG="+prog+"&FIRST=1")
}

function DlvCustReport()
{
 SaveBackHref("REPBACK")
 var to="w4dlvlk.jsp?JB="+GetJB()+"&REPN=DLVLK&FIRST=1"
 SubMenu4(to)
}

function DlvCustNoReport()
{
 SaveBackHref("HRFB")
 var to="w4dlvno.jsp?JB="+GetJB()+"&FIRST=1"
 DoJspLink(to,3)
}

function RepTrh(it)
{
 if ( typeof it == 'undefined' ) it='0'

 SaveBackHref("HRFB")
 var to="w4reptrh.jsp?JB="+GetJB()+"&ITEMS="+it+"&FIRST=1"
 self.location.replace(to)
}

function CompensationReport()
{
 SaveBackHref("REPBACK")
 DoJspLink("w4reppzm.jsp?JB="+GetJB()+"&FIRST=1",3)
}

function DeletedBidsList(it)
{
 SaveBackHref("HRFB")
 var to="w4dbithm.jsp?JB="+GetJB()+"&FIRST=1"
 DoJspLink(to,3)
}

function NewCusReport(it)
{
 SaveBackHref("HRFB")
 var to="w4newcus.jsp?JB="+GetJB()+"&FIRST=1"
 DoJspLink(to,3)
}

/*
function DlvTimeReport()
{
 SaveBackHref("REPBACK")

 var to="w4rep.jsp?JB="+GetJB()+"&REPN=TIMDLV&PROG=W4TIMDLV&FIRST=1"
 SubMenu4(to,3)
}
*/

function PrepTimeReport()
{
 SaveBackHref("HRFB")

 var to="w4tmprep.jsp?JB="+GetJB()+"&FIRST=1"
 DoJspLink(to,3)
}

function DlvTimeReport()
{
 SaveBackHref("HRFB")
 DoJspLink("w4timsp.jsp?JB="+GetJB()+"&FIRST=1",3)
}

function DlvRepYearMonth()
{
 SaveBackHref("HRFB")
 DoJspLink("w4mslyr.jsp?JB="+GetJB()+"&FIRST=1",3)
}

function DlvPwrLnkRep()
{
 SaveBackHref("REPBACK")
 var to="w4rep.jsp?JB="+GetJB()+"&REPN=W4DHZMSL&PROG=W4DHZMSL&FIRST=1"
 SubMenu4(to)
}

function DepPerDatesRep()
{
 SaveBackHref("REPBACK")
 var to="w4deprkz.jsp?JB="+GetJB()+"&FIRST=1"
 SubMenu4(to)
}

function Back(opt)
{
 <%@ include file="w4prsmnback.jsp" %>
 self.location.replace("w4reports.jsp?JB="+GetJB())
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
 <m:exec expr='D ^%W1HD("DLVREPORTS")' />

 <m:exec expr='D ^%W1WEBMN("DLVREPORTS")' />
 </m:if>

 <m:if expr='+$$NEWMENU^W4PRM'>
  <m:exec expr='D ^%W1WEBMN("DLVREPORTS^DLVREPORTS")' />
 </m:if>

</m:session>

</body> 
</html>


















































































