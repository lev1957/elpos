<html>
<head>
<title>Custom Reports</title>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S EEFROM="W4CUSREP" D ^%W1ARG' /> 
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4CUSREP")' />
</m:if>
<m:exec expr='S EEFROM="W4CUSREP" D ^W3CSS' /> 

<header>
<script>
<%@ include file="w1procg.jsp" %>
<%@ include file="w4lkhhot.jsp" %>

function CustomsReport()
{
 SaveBack()
 DoJspLink("w4dlkpask.jsp?JB="+GetJB()+"&FIRST=1",3)
}

function CustomsConcReport()
{
 SaveBack()
 DoJspLink("w4dlkmask.jsp?JB="+GetJB()+"&FIRST=1",3)
}

function DebtReport()
{
 SaveBack()
 DoJspLink("w4dhv.jsp?JB="+GetJB()+"&FIRST=1",3)
}

function ReceiptesReport()
{
 SaveBackHref("HRFREP")
 DoJspLink("w4rep.jsp?JB="+GetJB()+"&REPN=W4DCB&PROG=W4DCB&FIRST=1",3)
}

function InvoiceReceiptesReport()
{
 SaveBack()
 DoJspLink("w4repscr.jsp?JB="+GetJB()+"&REPN=W4DHMK&FIRST=1",3)
}

function DlvDocsReport()
{
 SaveBack()
 DoJspLink("w4repscr.jsp?JB="+GetJB()+"&REPN=W4DTM&FIRST=1",3)
}

function InvoicesReport()
{
 SaveBackHref("REPBACK")
 SubMenu4("w4rep.jsp?JB="+GetJB()+"&REPN=DHBN&FIRST=1",3)
}

function CreditOrdersReport()
{
 SaveBackHref("REPBACK")
 SubMenu4("w4rep.jsp?JB="+GetJB()+"&REPN=HZHL&PROG=W4HZHL&FIRST=1",3)
}

function PraonReport()
{
 SaveBackHref("HRFB")
 DoJspLink("w4dpraon.jsp?JB="+GetJB()+"&FIRST=1",3)
}

function OpenCreditOrdersReport()
{
 SaveBackHref("HRFREP")
 DoJspLink("w4rep.jsp?JB="+GetJB()+"&REPN=HZHL2&PROG=W4HZHL2&FIRST=1",3)
}

function ClubCustomsReport()
{
 SaveBackHref("HRFREP")
 DoJspLink("wlmask.jsp?JB="+GetJB()+"&FIRST=1",3)
}

function SaveBack()
{
 SaveBackHref("REFBACK")
}

function Back(opt)
{
 <%@ include file="w4prsmnback.jsp" %>
 if ( BackHref("HRFB") ) { return ; }
 DoJspLink("w4cust.jsp?JB="+GetJB())
}

function OnLoad()
{
<%@ include file="w4prsmndo.jsp" %>
}
</script>
</head>

<body onLoad="OnLoad()">

 <m:if expr='+$$NEWMENU^W4PRM=0'>
 <m:exec expr='D ^%W1HD("CUSTOMERSREPORTS")' />

 <m:exec expr='D ^%W1WEBMN("CUSREP")' />
 </m:if>

 <m:if expr='+$$NEWMENU^W4PRM'>
  <m:exec expr='D ^%W1WEBMN("CUSREP^CUSTOMERSREPORTS")' />
 </m:if>


<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
</m:session>
</body>
</html>


