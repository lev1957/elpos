
<html>
<!--  ----------- w4checks.jsp ------------- -->      
<head>
<title>Customers menu</title>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S EEFROM="W4CUST" D ^%W1ARG' /> 
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4CHECKS")' />
</m:if>

<m:exec expr='D ^W3CSS D KILL^%W1PRM("DAT")' /> 
<m:exec expr='S EEFROM="W4CUST" I $G(%ARG("MSD")) D PUT^%W1PRM("MSD",%ARG("MSD"))' /> 
<m:exec expr='S EEFROM="W4CUST" I +$G(MSD)=0 S MSD=$$GET^%W1PRM("MSD")' /> 

<script>

<%@ include file="w1procg.jsp" %>

var noIfrHide

function Back(opt)
{
 DoJspLink("w4bo.jsp?JB="+GetJB())
}

function UserAccountsTable()
{
 SaveBack()
 var to="w4sp.jsp?JB="+GetJB()+"&SCR=W4ACNT&GLOB=W4ACNT&TMP=TMP&FIRST=1"
 DoJspLink(to)
}

function DepositionPreparation()
{
 SaveBackHref("HRFCHECKS")
 DoJspLink("w4hfkls.jsp?JB="+GetJB()+"&FIRST=1")
}

function CheckPowerClosing(VIEW)
{
 if ( typeof VIEW == 'undefined' ) VIEW=0
 SaveScrollY(self,"W4LKH")
 SaveBackHref("HRFCLS")

 DoJspLink("w4hfk.jsp?JB="+GetJB()+"&FIRST=1&NOMHFK=-1&VIEW="+VIEW)
}

function SaveBack()
{
 SaveBackHref("HRFB")
}

function OnLoad()
{
<%@ include file="w4prsmndo.jsp" %>
}


</script>

</head>

<body class="bodybg" onLoad="OnLoad()" >

 <m:if expr='+$$NEWMENU^W4PRM=0'>
   <m:exec expr='D ^%W1HD("CHECKSYSTEM")' />
   <m:exec expr='D ^%W1WEBMN("CHECKS")' />
  </m:if>

  <m:if expr='+$$NEWMENU^W4PRM'>
   <m:exec expr='D ^%W1WEBMN("CHECKS^CHECKSYSTEM")' />
  </m:if>

</m:session>

</body> 
</html>


















































































