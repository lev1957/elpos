<html>
<head>
<title>Custom Reports</title>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S EEFROM="W4CMPNREP" D ^%W1ARG' /> 
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4CMPNREP")' />
</m:if>
<m:exec expr='S EEFROM="W4CMPNREP" D ^W3CSS' /> 

<header>
<script>
<%@ include file="w1procg.jsp" %>

function SaveBack()
{
 SaveBackHref("HRFW")
}

function CibusReport()
{
 SaveBack()
 DoJspLink("w4dcib.jsp?JB="+GetJB()+"&FIRST=1",3)
}

function ValueCardReport()
{
 SaveBackHref("REFBACK")
 DoJspLink("w4repscr.jsp?JB="+GetJB()+"&REPN=W4VCREP&FIRST=1",3)
}

function ValueCardLoadReport()
{
 SaveBackHref("REFBACK")
 DoJspLink("w4repscr.jsp?JB="+GetJB()+"&REPN=W4VCLREP&FIRST=1",3)
}

function TenbisReport()
{
 SaveBack()
 DoJspLink("wtbrep.jsp?JB="+GetJB()+"&FIRST=1",3)
}

function CouponPhoneReport()
{
 SaveBack()
 DoJspLink("w4cprep.jsp?JB="+GetJB()+"&FIRST=1",3)
}

function MyCheckReport()
{
 SaveBack()
 DoJspLink("w4dmc.jsp?JB="+GetJB()+"&FIRST=1",3)
}

function BLReport()
{
 SaveBack()
 DoJspLink("wbrep.jsp?JB="+GetJB()+"&FIRST=1",3)
}

function MPReport()
{
 SaveBack()
 DoJspLink("wmprep.jsp?JB="+GetJB()+"&FIRST=1",3)
}

function CmprCmpnReport()
{
 SaveBack()
 var to="w4tbchsv.jsp?JB="+GetJB()+"&FIRST=1"
 DoJspLink(to,3) 
}

function CibusErrorReport()
{
 SaveBack()
 var to="w4dciber.jsp?JB="+GetJB()+"&FIRST=1"
 DoJspLink(to,3) 
}

function KashCashReport()
{
 SaveBack()
 DoJspLink("w4dkc.jsp?JB="+GetJB()+"&FIRST=1",3)
}

function Back(opt)
{
 if ( BackHref("HRFB") ) { return ; }
 DoJspLink("w4reports.jsp?JB="+GetJB())
}

function OnLoad()
{
 <%@ include file="w4prsmndo.jsp" %>
}
</script>
</head>

<body onLoad="OnLoad()" >

 <m:if expr='+$$NEWMENU^W4PRM=0'>
 <m:exec expr='D ^%W1HD("COMPANYCARDSREPORTS")' />

 <m:exec expr='D ^%W1WEBMN("CMPNCARD")' />
 </m:if>

 <m:if expr='+$$NEWMENU^W4PRM'>
  <m:exec expr='D ^%W1WEBMN("CMPNCARD^COMPANYCARDSREPORTS")' />
 </m:if>

</m:session>
</body>
</html>







