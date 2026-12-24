
<html>
<!--  ----------- w4suppl.jsp ------------- -->      
<head>
<title>Suppliers menu</title>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S EEFROM="W4SUPPL" D ^%W1ARG' /> 
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4SUPPL")' />
</m:if>
<m:exec expr='D INIT^W4SUPPL' /> 

<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="w4mlytbl.jsp" %>
<%@ include file="w4askpsw.jsp" %>
<%@ include file="w4city.jsp" %>

var noIfrHide

function Back(opt)
{
 if ( BackHref("HRFMLY") ) return
 DoJspLink("w4bo.jsp?JB="+GetJB())
}

function MlTnQReport()
{
 SaveBackHref("HRFB")
 DoJspLink("w4mltnq.jsp?JB="+GetJB()+"&FIRST=1")
}

function MlTnInReport()
{
 SaveBack("REPBACK")
 SubMenu3("w4rep.jsp?JB="+GetJB()+"&REPN=MLTNIN&FIRST=1")
}

function ParTnReport()
{
 SaveBack('REFBACK')
 DoJspLink("w4partnask.jsp?JB="+GetJB()+"&FIRST=1")
}

function RamatMlayReport()
{
 SaveBackHref("HRFREP")
 DoJspLink("w4rep.jsp?JB="+GetJB()+"&REPN=W4RMMLY&FIRST=1")
}

function MlayMinReport()
{
 SaveBackHref("HRFREP")
 DoJspLink("w4rep.jsp?JB="+GetJB()+"&REPN=W4MLMIN&FIRST=1")
}

function MlyTables()
{
 SaveBack()
 DoJspLink("w4mlytbl.jsp?JB="+GetJB()+"&FIRST=1")
}

function Order2Supplier()
{
 SaveBack("HRFB")
 DoJspLink("w4spdoc.jsp?JB="+GetJB()+"&VD=IHZ&FIRST=1")
}

function IncomeInvoices(arm)
{
 SaveBack("HRFB")
 var dop=""
 if ( arm=='0' ) dop='&ARM=1'
 DoJspLink("w4spdoc.jsp?JB="+GetJB()+"&VD=IHB&FIRST=1"+dop)
}

function IncomeDlvDoc()
{
 SaveBack("HRFB")
 DoJspLink("w4spdoc.jsp?JB="+GetJB()+"&VD=ITM&FIRST=1")
}

function IncomeDlvBackDoc()
{
 SaveBack("HRFB")
 DoJspLink("w4spdoc.jsp?JB="+GetJB()+"&VD=ITZ&FIRST=1")
}

function IncomeDebetInvoices(arm)
{
 var dop=""
 if ( arm=='0' ) dop='&ARM=1'
 SaveBack("HRFB")
 DoJspLink("w4spdoc.jsp?JB="+GetJB()+"&VD=IHBZ&FIRST=1&INVC=8"+dop)
}

function TkDocs()
{
 SaveBack("HRFB")
 DoJspLink("w4tkdoc.jsp?JB="+GetJB()+"&HOW=2&FIRST=1")
}

function Payments(opt)
{
 if ( typeof opt == 'undefined' ) opt=""
 SaveBack("HRFB")
 var to="w4spdoc.jsp?JB="+GetJB()+"&VD=IPY&FIRST=1&ADV="+opt
 DoJspLink(to)
}

function ChkSpkReport()
{
 SaveBack("HRFB")
 DoJspLink("w4chkspk.jsp?JB="+GetJB()+"&FIRST=1")
}

function BankAccountsTable()
{
 SaveBack("HRFB")
 DoJspLink("w4sp.jsp?JB="+GetJB()+"&SCR=W4ACNT&GLOB=W4ACNT&TMP=TMP&FIRST=1")
}

function ProfitPercentTable()
{
 SaveBack("HRFB")
 var to="w4mlahrv.jsp?JB="+GetJB()+"&FIRST=1"
DoJspLink(to)
}

function InventoryBalancesRepairing()
{
 AskPsw()
}

function PswOk()
{
 var prm="w4suppl.PswOk"
 var a=<m:serverExec expr='D PUT^%W1PRM("MLMLREST",0) J MLJ^W4MLREST(JB) W 1' varName='PRM' varValue='prm' />
 GetId("divwork").style.top="400px"
 GetId("divwork").style.visibility="visible"
 CompReport("MLMLREST")
}

function SaveBack(IND)
{
 SaveBackHref(IND)
}

function OnLoad()
{
 SetScrollY("MENUSUPPL")
 <%@ include file="w4prsmndo.jsp" %>
}

function OnUnload()
{
}


</script>

</head>

<body class="bodybg" style="overflow-x:hidden" onLoad="OnLoad()" onUnload="OnUnload()" >

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

 <div align="center" id="divwork" style="position:absolute;top=0;visibility:hidden">
  <input type="text" id="work" size="<m:out expr='$$^W4WORKSZ' />">
 </div>

  <m:if expr='+$$NEWMENU^W4PRM=0'>
   <m:exec expr='D ^%W1HD("SUPPLSYSTEM")' />
   <m:exec expr='D ^%W1WEBMN("SUPPL")' />
  </m:if>

  <m:if expr='+$$NEWMENU^W4PRM'>
   <m:exec expr='D ^%W1WEBMN("SUPPL^SUPPLSYSTEM")' />
  </m:if>

</m:session>

</body> 
</html>


















































































