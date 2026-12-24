
<html>
<!--  ----------- w4reports.jsp ------------- -->      
<head>
<title>Queries And Reports</title>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S EEFROM="W4REPORTS" D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4REPORTS")' />
</m:if>
<m:exec expr='D ^W3CSS D KILL^%W1PRM("ABCTOPDN"),KILL^%W1PRM("ABCTOPDNVIS"),KILL^%W1PRM("MANYREPS"),KILL^%W1PRM("DLVREP") D:$G(%ARG("MSD")) PUT^%W1PRM("MSD",%ARG("MSD"))' /> 
<m:exec expr='I +$G(MSD)=0 S MSD=$$GET^%W1PRM("MSD")' /> 
<m:exec expr='I $G(%ARG("FIRST")) D CLEAR^W4STACK("HRFREP"),CLEAR^W4STACK("REPBACK")' /> 

<script>

<%@ include file="w1procg.jsp" %>

function ShowPsw()
{
 noIfrHide=0;
 var fr=document.getElementById("ifr")
 var to="w4chkpsw.jsp?JB="+GetJB()
 fr.src=to
 //alert("src="+fr.src)
 fr.style.left="180px"
 fr.style.width="420px"
 fr.style.height="450px"
 fr.style.top="60px"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function PswOK()
{
}

function OptClick(opt)
{
 var ifr=GetId("ifr")
 
 if (ifr !== undefined && ifr !== null )
  { if (ifr.style.visibility == 'visible' ) return ;}

}

function ManyReport()
{
 SaveBack()
 DoJspLink("w4manyrep.jsp?JB="+GetJB()+"&FIRST=1")
}

function IncomeReport()
{
 SaveBack()
 DoJspLink("w4maaz.jsp?JB="+GetJB()+"&FIRST=1")
}

function ZReport()
{
 SaveBack()
 DoJspLink("w4zrep.jsp?JB="+GetJB()+"&FIRST=1")
}

function DepReportPerMonth()
{
 SaveBack()
 DoJspLink("w4deprep.jsp?JB="+GetJB()+"&FIRST=1")
}

function GroupReportPerMonth()
{
 SaveBack()
 DoJspLink("w4kvzrep.jsp?JB="+GetJB()+"&FIRST=1")
}

function RepYearMonth()
{
 SaveBack()
 DoJspLink("w4totyr.jsp?JB="+GetJB()+"&FIRST=1")
}

function DlvRepYearMonth()
{
 SaveBack()
 DoJspLink("w4mslyr.jsp?JB="+GetJB()+"&FIRST=1")
}

function SaveBack()
{
 var win=self
 <m:if expr='$$NEWMENU^W4PRM'>
  win=parent
 </m:if> 

 PutHrf("HRFB-S",HrefWithoutFirst(win))
}

function SaveRepBack()
{
 var win=self
 <m:if expr='$$NEWMENU^W4PRM'>
  win=parent
 </m:if> 

 PutHrf("REPBACK-S",HrefWithoutFirst(win))
}

function PayReport()
{
 SaveRepBack()
 var to="w4rep.jsp?JB="+GetJB()+"&REPN=W4DPAY&PROG=W4DPAY&FIRST=1"

 <m:if expr='$$SUPER^W3PRM'>
 to="w4rep.jsp?JB="+GetJB()+"&REPN=W4DPAYK&PROG=W4DPAYK&FIRST=1"
 </m:if>

 SubMenu3(to)
}

function MzmReport()
{
 SaveRepBack()
 var to="w4rep.jsp?JB="+GetJB()+"&REPN=W4DMZM&PROG=W4DMZM&FIRST=1"

 //DoJspLink(to)
 SubMenu3(to)
}

function RestReport()
{
 SaveRepBack()
 SubMenu3("w4rep.jsp?JB="+GetJB()+"&REPN=W4DMSD&PROG=W4DMSD&FIRST=1")
}

function RestCustReport()
{
 SaveRepBack()
 SubMenu3("w4rep.jsp?JB="+GetJB()+"&REPN=W4DMSDL&PROG=W4DMSDL&FIRST=1")
}

function ShiftReport()
{
 SaveBack()
 DoJspLink("w4mrkm.jsp?JB="+GetJB()+"&FIRST=1")
}

function OrdersReport()
{
 var hrf=HrefWithoutFirst(self)
 PutHrf("HRFREP-S",hrf)
 //alert("w4reports.OrdersReport.hrf="+hrf)

 DoJspLink("w4rep.jsp?JB="+GetJB()+"&REPN=DOHMSD&FIRST=1")
}

function MonthPerDaysReport()
{
 SaveBack()
 DoJspLink("w4yom.jsp?JB="+GetJB()+"&FIRST=1")
}

function MonthComparisonReport()
{
 SaveBack()
 DoJspLink("w4yoms.jsp?JB="+GetJB()+"&FIRST=1")
}

function ProfitAndRateReport()
{
 SaveBack()
 DoJspLink("w4dprate.jsp?JB="+GetJB()+"&FIRST=1")
}


function CreditCardReport()
{
 SaveBackHref("REFBACK")
 DoJspLink("w4repscr.jsp?JB="+GetJB()+"&REPN=W4HZCA&MIN=2&FIRST=1")
}

function CreditCardManpikReport()
{
 SaveBack()
 DoJspLink("w4repca.jsp?JB="+GetJB()+"&FIRST=1")
}

function CrRepSolekManp()
{
 SaveRepBack()
 var to="w4rep.jsp?JB="+GetJB()+"&REPN=W4REPCA&PROG=W4REPCA&FIRST=1"
 SubMenu3(to)
}

function ZicuyCsrSiteReport()
{
 SaveRepBack()
 SubMenu3("w4rep.jsp?JB="+GetJB()+"&REPN=W4DZIC&PROG=W4DZIC&FIRST=1")
}

function ZicuySiteCsrReport()
{
 SaveRepBack()
 SubMenu3("w4rep.jsp?JB="+GetJB()+"&REPN=W4DZICS&PROG=W4DZICS&FIRST=1")
}

function CashReport()
{
 SaveBack()
 DoJspLink("w4cashrep.jsp?JB="+GetJB()+"&FIRST=1")
}

function TipReport()
{
 SaveRepBack()
 SubMenu3("w4rep.jsp?JB="+GetJB()+"&REPN=W4DTIP&PROG=W4DTIP&FIRST=1")
}

function DeletingReports()
{
 SaveBack()
 SubMenu3("w4delrep.jsp?JB="+GetJB()+"&FIRST=1")
}

function DiscountsReport()
{
 SaveRepBack()
 SubMenu3("w4rep.jsp?JB="+GetJB()+"&REPN=W4DHNH&PROG=W4DPHNH&FIRST=1")
}

function DiscountsShow()
{
 SaveRepBack()
 DoJspLink("w4dhnh.jsp?JB="+GetJB()+"&REP=H&FIRST=1")
}

function DiscountsGenReport()
{
 SaveRepBack()
 SubMenu3("w4rep.jsp?JB="+GetJB()+"&REPN=W4DHNA&PROG=W4DHNHA&FIRST=1")
}

function RepTrh(it)
{
 if ( typeof it == 'undefined' ) it='0'

 SaveBack()
 var to="w4reptrh.jsp?JB="+GetJB()+"&ITEMS="+it+"&FIRST=1"
 DoJspLink(to)
}

function RestReports()
{
 SubMenu3("w4restreports.jsp?JB="+GetJB()+"&FIRST=1")
}

function DlvReports()
{
 SubMenu3("w4dlvreports.jsp?JB="+GetJB()+"&FIRST=1")
}

function ItemsReports()
{
 //DoJspLink("w4itemsask.jsp?JB="+GetJB()+"&FIRST=1")
 SaveRepBack()
 SubMenu3("w4dp.jsp?JB="+GetJB()+"&FIRST=1")
}


function CustomersReports()
{
 SaveBack()
 SubMenu3("w4custrep.jsp?JB="+GetJB()+"&FIRST=1")
}

function WorkersReports()
{
 SaveBack()
 SubMenu3("w4workrep.jsp?JB="+GetJB()+"&FIRST=1")
}

function CmpnCardsReports()
{
 SaveBack()
 SubMenu3("w4cmpnrep.jsp?JB="+GetJB()+"&FIRST=1")
}

function NarrowPrintReports()
{
 SaveBack()
 SubMenu3("w4csrreports.jsp?JB="+GetJB()+"&FIRST=1")
}

function TimePrepReport()
{
 SaveBack()
 DoJspLink("w4timprp.jsp?JB="+GetJB()+"&FIRST=1")
}

function DlvTimeReport()
{
 SaveBack()
 DoJspLink("w4timsp.jsp?JB="+GetJB()+"&FIRST=1")
}

function Back(opt)
{
 if ( BackHref("HRFBACK")) return
 DoJspLink("w4bo.jsp?JB="+GetJB())
}

function OnLoad()
{
 <%@ include file="w4prsmndo.jsp" %>
 SetScrollY("MENUREP")
}


</script>

</head>

<body class="bodybg" onLoad="OnLoad()" >

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

 <m:if expr='+$$NEWMENU^W4PRM=0'>
  <m:exec expr='D ^%W1HD("QUERIESANDREPORTS")' />

  <m:exec expr='D ^%W1WEBMN("REP")' />
 </m:if>

 <m:if expr='+$$NEWMENU^W4PRM'>
  <m:exec expr='D ^%W1WEBMN("REP^QUERIESANDREPORTS")' />
 </m:if>
</m:session>

</body> 
</html>


















































































