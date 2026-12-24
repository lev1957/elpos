<html>
<head>
<title>Custom Reports</title>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S EEFROM="W4SHAON" D ^%W1ARG' /> 
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4WORKREP")' />
</m:if>

<m:exec expr='D KILL^%W1PRM("MEDATRPR") D ^W3CSS' /> 

<header>
<script>
<%@ include file="w1procg.jsp" %>

function SaveBack()
{
 SaveBackHref("HRFC")
}

function SaveHrfBack()
{
 SaveBackHref("HRFBACK")
}

function Reports()
{
 SaveBack()
 SubMenu3("w4workrep.jsp?JB="+GetJB()+"&WORKCLOCK=1&FIRST=1")
}

function WorkersTable()
{
 SaveBackHref("HRFSPV")
 DoJspLink("w4spv.jsp?JB="+GetJB()+"&SCR=W4LEVPR&GLOB=NAME&NODEL=1&HD=EMPTABLE&FIRST=1&FREE=1")
}

function WorkersGroupTable()
{
 SaveBackHref("HRFSPV")
 DoJspLink("w4spv.jsp?JB="+GetJB()+"&SCR=W4LEVKVZ&GLOB=LEVKVZ&NODEL=1&HD=WORKERSGROUPTABLE&&FIRST=1")
}

function GroupWorkersTable()
{
 SaveBackHref("HRFEMP")
 var to="w4gremp.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GET^%W1PRM("MSD")' />&PAIL=1&FIRST=1"
 DoJspLink(to)
}

function WorkersAndTipTable()
{
 SaveBackHref("HRFB")
 DoJspLink("w4sp.jsp?JB="+GetJB()+"&SCR=W4LEVTB&GLOB=NAME&NODEL=1&FIRST=1")
}

function HolidaysTable()
{
 SaveBackHref("HRFB")
 DoJspLink("w4sp.jsp?JB="+GetJB()+"&SCR=LEVHAG&GLOB=TMPHAG&FIRST=1")
}

function SalaryTable()
{
 ShowPsw(3)
}

function WorkTimeRepair()
{
 setCookie("GRWT"+GetJB(),"",0)
 ShowPsw('TIKYAD')
}

function WorkTimeGroupRepair()
{
 setCookie("GRWT"+GetJB(),1,1)
 ShowPsw('TIKYAD')
}

function AbsencePerCauses()
{
 SaveHrfBack()
 to="w4rprabs.jsp?JB="+GetJB()+"&FIRST=1"
 DoJspLink(to)
}

function AddPayments()
{
 SaveHrfBack()
 to="w4rprabs.jsp?JB="+GetJB()+"&MKDM=1&FIRST=1"
 DoJspLink(to)
}

function CouriersTable()
{
 SaveBackHref("HRFB")

 <m:if expr='$$SLAU^W4PRM'>
  var to="w4tbpsl.jsp?JB="+GetJB()+"&FIRST=1"
  DoJspLink(to)
  return
 </m:if>

 var to="w4sp.jsp?JB="+GetJB()+"&GLOB=P1SL&FIRST=1"
 <m:if expr='$$SLCEVA^W4PRM'>
 to=to+"&SCR=P1SLCV"
 </m:if>

 DoJspLink(to)
}

function AddWorkers2Bio()
{
 SaveBackHref("HRFCLK")
 var to="w4clk.jsp?JB="+GetJB()+"&VP=CLK&VZ=ADDWORKERS2BIO&FIRST=1"
 DoJspLink(to)
}

function BioWorkersList()
{
 SaveBackHref("HRFB")
 var to="w4biolst.jsp?JB="+GetJB()
 DoJspLink(to)
}

function PswOk(lvl)
{
 if ( lvl == 'TIKYAD' )
 {
   SaveBack()
   var gr=getCookie("GRWT"+GetJB())
   if ( gr==null || gr == undefined ) gr=''
   setCookie("GRWT"+GetJB(),"",0)

   DoJspLink("w4rpr.jsp?JB="+GetJB()+"&GROUP="+gr)
 }

 if ( lvl == '3' )
 {
  SaveBackHref("HRFB")
  DoJspLink("w4sp.jsp?JB="+GetJB()+"&SCR=W4TBSLR&FIRST=1")
 }
}

function TeavProt()
{
  SaveBackHref("HRFB")
  var to="w4tvprot.jsp?JB="+GetJB()+"&FIRST=1"
  DoJspLink(to)
}

function DAProt()
{
  SaveBackHref("HRFB")
  var to="w4daprot.jsp?JB="+GetJB()+"&FIRST=1"
  DoJspLink(to)
}

function WorkPsw2()
{
 SaveBackHref("HRFB")
 DoJspLink("w4sp.jsp?JB="+GetJB()+"&SCR=W4PSWDRG&GLOB=NAME&NODEL=1&MNL=1&FIRST=1")
}

function Back(opt)
{
 if ( BackHref("HRFM") ) { return ; }
 DoJspLink("w4bo.jsp?JB="+GetJB())
}

function ShowPsw(lvl)
{
 noIfrHide=0;
 var fr=document.getElementById("ifr")
 var to="w4chkpsw.jsp?JB="+GetJB()+"&LVL="+lvl
 fr.src=to
 //alert("src="+fr.src)
 fr.style.left="10%"
 if ( TabletValue() == 2 ) fr.style.left="250px"
 fr.style.width="<m:out expr='$$^W4KF(350,1)' />px"

 <m:if expr='$$GETP^%W1PRM("W4BO")&$$NEWMENU^W4PRM&$$1024^W4WDSCR'>
  fr.style.left="3%"
  fr.style.width="90%"
 </m:if>
 <m:if expr='$$GETP^%W1PRM("W4BO")&$$NEWMENU^W4PRM&(+$$1024^W4WDSCR=0)'>
  fr.style.left="15%"
  fr.style.width="70%"
 </m:if>

 fr.style.height="<m:out expr='$$^W4KF(580,1)' />px"
 fr.style.top="<m:out expr='$$^W4KF(60,1)' />px"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function OnLoad()
{
<%@ include file="w4prsmndo.jsp" %>
}
</script>
</head>

<body onLoad="OnLoad()">

 <m:if expr='+$$NEWMENU^W4PRM=0'>
   <m:exec expr='D ^%W1HD("WORKERSCLOCKSYSTEM")' />
   <m:exec expr='D ^%W1WEBMN("WORKCLOCK")' />
  </m:if>

  <m:if expr='+$$NEWMENU^W4PRM'>
   <m:exec expr='D ^%W1WEBMN("WORKCLOCK^WORKERSCLOCKSYSTEM")' />
  </m:if>


<iframe name="cwindow" id="ifr" class="ifr"></iframe>

</m:session>
</body>
</html>


