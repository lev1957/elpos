<html>
<head>
<!-- --------------------- W4NETHD.JSP --------------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<m:exec expr='S JB=$G(%ARG("JB")) D ^%W1ARG,^W3CSS,^W4CSS D PUT^%W1PRM("MSDR",$G(%ARG("MSDR"))) S %W1LNG=$$GET^%W1PRM("LNG") S:%W1LNG["UNDEF" %W1LNG="H" D:$$DIF^%L1TIME($H,$$TIME^%W1PRM("PSW"))>1 KILL^%W1PRM("PSW")' />

<%@ include file="w1jbarg.jsp" %>

<style>
.hdtd{
 cursor:pointer;
 color:<m:out expr='$$MENUBO^W3CSS($$COLOR^W3CSS)'/>;
 font-size:<m:out expr='$$^W3FSZ(10)'/>;
 font-weight:bold
} 
</style>

<script>
<%@ include file="w1procg.jsp" %>
<%@ include file="w4nethdproc.jsp" %>

function ShowHead()
{
 //alert ( CheckPassword() )
 if ( CheckPassword() === 0) return ;

 if ( CheckPassword() <1 )
   { MsgA("PSWINVALID") ; PswFocus(); return ;}

 var to="w4net.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />"
 parent.location.replace(to)
}

function ToRestRegistry()
{
 var to="w3msdrg.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&NET=1"
 parent.bd.location.replace(to)
}

function ToShowOrders()
{
 var to="w3rcvr.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&NET=1"
 parent.bd.location.replace(to)
}

function ToBaseTfr()
{
 var FirstMsd="<m:out expr='+$O(^|$$^W3MAIN|W3MSDR(+$G(%ARG("MSDR")),""))' />"
 if ( +FirstMsd == 0 ) return
 var to="w4mitems.jsp?JB="+GetJB()+"&MSD="+FirstMsd+"&NET=1&FIRST=1"
 parent.bd.location.replace(to)
}

function ToPrtNet()
{
  PutHrf("HRFBACK",GetStam())
  var to="w3stam.jsp?JB="+GetJB()+"&TXT=WAIT"
  parent.bd.location.replace(to)
  setTimeout('ToPrtNet1()',400)
}

function ToPrtNet1()
{
  var to="w4prtnet.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&FIRST=1"
  parent.bd.location.replace(to)
}

function ToGrNet()
{
  PutHrf("HRFBACK",GetStam())
  var to="w4kvznet.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&FIRST=1"
  parent.bd.location.replace(to)
}

function ToNetSalesReport()
{
  var to="w4gapntd.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&REPN=W4GAPNTD&REPNAME=NETSALESREPORT&FIRST=1"
  parent.bd.location.replace(to)
}

function ToNetSalesSrcReport()
{
  var to="w4gapntd.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&REPN=W4GAPNTM&REPNAME=NETSALESSRCREPORT&FIRST=1"
  parent.bd.location.replace(to)
}

function ToNetItemsReport()
{
  var to="w4itrep.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&FIRST=1"
  parent.bd.location.replace(to)
}

function ToNetTimeReport()
{
  var to="w4nettim.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&FIRST=1"
  parent.bd.location.replace(to)
}

function ToNetCredReport()
{
  var to="w4rep.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&REPN=W4LKTN&PROG=W4LKTN&NETREP=1&FIRST=1"
  parent.bd.location.replace(to)
}

function ToNetCashReport()
{
  var to="w4rep.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&REPN=W4MNYZ&PROG=W4MNYZ&NETREP=1&FIRST=1"
  parent.bd.location.replace(to)
}

function ToCashDelReport()
{
  var to="w4rep.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&REPN=W4MZB&PROG=W4MZB&NETREP=1&FIRST=1"
  parent.bd.location.replace(to)
}

function ToPosReport()
{
  var to="w4rep.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&REPN=W4DPOS&PROG=W4DPOS&NETREP=1&FIRST=1"
  parent.bd.location.replace(to)
}

function ToNetTfkOvdReport()
{
  PutHrf("HRFREP","w3stam.jsp?JB="+GetJB())
  var to="w4rep.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&REPN=W4TFKNET&PROG=W4TFKNET&NETREP=1&FIRST=1"
  parent.bd.location.replace(to)
}

function ToWhatNow(sug)
{
  if ( typeof sug=='undefined' ) sug=0
  var to="w4msdmzv.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&NET=1&FIRST=1"
  if ( sug > 0) to=to+"&TBSUG="+sug
  
  parent.bd.location.replace(to)
}

function ToRestigoProtocol()
{
  var to="w4rstgnet.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&NET=1&FIRST=1"
  parent.bd.location.replace(to)
}

function ToDlvNoReport()
{
  var to="w4dlvnon.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&NET=1&FIRST=1"
  parent.bd.location.replace(to)
}

function ToNetClockReport()
{
  var to="w4rep.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&REPN=W4CLKNET&PROG=W4CLKNET&NETREP=1&FIRST=1"
  parent.bd.location.replace(to)
}

function ToNetSlReport()
{
  var to="w4rep.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&REPN=W4SLNET&PROG=W4SLNET&NETREP=1&FIRST=1"
  parent.bd.location.replace(to)
}

function NetZicReport()
{
  var to="w4rep.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&REPN=W4NETZIC&PROG=W4NETZIC&NETREP=1&FIRST=1"
  parent.bd.location.replace(to)
}

function NetZc4WbReport()
{
  var to="w4rep.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&REPN=W4DZC4WB&PROG=W4DZC4WB&NETREP=1&FIRST=1"
  parent.bd.location.replace(to)
}

function TblMgr()
{
  var to="w4tbmnlnet.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&FIRST=1"
  parent.bd.location.replace(to)
}

function MgrAuth()
{
  var to="w4mnlnet.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&FIRST=1"
  parent.bd.location.replace(to)
}

function SendAgain()
{
  var to="w4netsnd.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&FIRST=1"
  parent.bd.location.replace(to)
}

function OnLoad()
{
 var wd=screen.availWidth
 var prm="w4main.OnLoad;"+wd
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("WDSCR",PRM) W 1' varName='PRM' varValue='prm' />

 var platform=navigator.platform.indexOf("Mac")
 if ( platform > -1 )
 {
  var a1=<m:serverExec expr='D PUT^%W1PRM("OSMAC",1) W 1' varName='PRM' varValue='prm' />
 }
 else
 {
  var a1=<m:serverExec expr='D PUT^%W1PRM("OSMAC",0) W 1' varName='PRM' varValue='prm' />
 } 
 
 Stam()
 <m:if expr='+$$GET^%W1PRM("PSW")=0' >
  PswFocus()
 </m:if>
}
</script>

</head>

<body onLoad='OnLoad()' class="noselect" >
<div align="center" >

 <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">
    <m:out expr='$$^%W1DICT("NETMANAGMENT")' /> : 
    <m:out expr='$$H2U^%L1FRM($$NAME^W3MSDR($G(%ARG("MSDR"))))' />
   </td>
  </tr> 
 </table>

<table class="tblmenu" id="menu" dir="<m:out expr='$$^%W1DIR' />" width="100%" border="0" >
 <tr>
   <td onClick='ToRestRegistry()' class='hdtd'
     onMouseOver="this.style.color='blue'"
     onMouseOut="this.style.color='<m:out expr='$$MENUBO^W3CSS($$COLOR^W3CSS)'/>'"
   >
   <m:out expr='$$^%W1DICT("RESTREGISTRY")' />
   </td>
   <td>&nbsp;|&nbsp;</td>

   <td onClick='ToShowOrders()' class='hdtd'
     onMouseOver="this.style.color='blue'"
     onMouseOut="this.style.color='<m:out expr='$$MENUBO^W3CSS($$COLOR^W3CSS)'/>'"
   >
   <m:out expr='$$^%W1DICT("SHOWORDERS")' />
   </td>
   <td>&nbsp;|&nbsp;</td>

   <td onClick='ToBaseTfr()' class='hdtd'
     onMouseOver="this.style.color='blue'"
     onMouseOut="this.style.color='<m:out expr='$$MENUBO^W3CSS($$COLOR^W3CSS)'/>'"
   >
   <m:out expr='$$^%W1DICT("BASETFR")' />
   </td>
   <td>&nbsp;|&nbsp;</td>

   <td onClick='ToPrtNet()' class='hdtd'
     onMouseOver="this.style.color='blue'"
     onMouseOut="this.style.color='<m:out expr='$$MENUBO^W3CSS($$COLOR^W3CSS)'/>'"
   >
   <m:out expr='$$^%W1DICT("ITEMSMANAGMENT")' />
   </td>
   <td>&nbsp;|&nbsp;</td>

   <td onClick='ToGrNet()' class='hdtd'
     onMouseOver="this.style.color='blue'"
     onMouseOut="this.style.color='<m:out expr='$$MENUBO^W3CSS($$COLOR^W3CSS)'/>'"
   >
   <m:out expr='$$^%W1DICT("ITEMSGROUPMANAGMENT")' />
   </td>
   <td>&nbsp;|&nbsp;</td>

   <td onClick='ToNetSalesReport()' class='hdtd'
     onMouseOver="this.style.color='blue'"
     onMouseOut="this.style.color='<m:out expr='$$MENUBO^W3CSS($$COLOR^W3CSS)'/>'"
   > 
     <m:out expr='$$^%W1DICT("NETSALESREPORT")' />
   </td>

   <td>&nbsp;|&nbsp;</td>

   <td onClick='ToNetSalesSrcReport()' class='hdtd'
      onMouseOver="this.style.color='blue'"
      onMouseOut="this.style.color='<m:out expr='$$MENUBO^W3CSS($$COLOR^W3CSS)' />'"
   >
    <m:out expr='$$^%W1DICT("NETSALESSRCREPORT")' />
   </td>

   <td>&nbsp;|&nbsp;</td>

   <td onClick='ToNetItemsReport()' class='hdtd'
     onMouseOver="this.style.color='blue'"
     onMouseOut="this.style.color='<m:out expr='$$MENUBO^W3CSS($$COLOR^W3CSS)'/>'"
   > 
     <m:out expr='$$^%W1DICT("NETITEMSREPORT")' />
   </td>
   <td>&nbsp;|&nbsp;</td>

   <td onClick='ToNetTimeReport()' class='hdtd'
     onMouseOver="this.style.color='blue'"
     onMouseOut="this.style.color='<m:out expr='$$MENUBO^W3CSS($$COLOR^W3CSS)'/>'"
   > 
     <m:out expr='$$^%W1DICT("DLVTIMEREPORT")' />
   </td>
   <td>&nbsp;|&nbsp;</td>

   <td onClick='ToNetCredReport()' class='hdtd'
     onMouseOver="this.style.color='blue'"
     onMouseOut="this.style.color='<m:out expr='$$MENUBO^W3CSS($$COLOR^W3CSS)'/>'"
   > 
     <m:out expr='$$^%W1DICT("NETCREDREPORT")' />
   </td>
   <td>&nbsp;|&nbsp;</td>

   <td onClick='ToNetCashReport()' class='hdtd'
     onMouseOver="this.style.color='blue'"
     onMouseOut="this.style.color='<m:out expr='$$MENUBO^W3CSS($$COLOR^W3CSS)'/>'"
   > 
     <m:out expr='$$^%W1DICT("NETCASHREPORT")' />
   </td>
   <td>&nbsp;|&nbsp;</td>

   <td onClick='ToCashDelReport()' class='hdtd'
     onMouseOver="this.style.color='blue'"
     onMouseOut="this.style.color='<m:out expr='$$MENUBO^W3CSS($$COLOR^W3CSS)'/>'"
   > 
     <m:out expr='$$^%W1DICT("NETCASHDELREPORT")' />
   </td>
   <td>&nbsp;|&nbsp;</td>

   <td onClick='ToPosReport()' class='hdtd'
     onMouseOver="this.style.color='blue'"
     onMouseOut="this.style.color='<m:out expr='$$MENUBO^W3CSS($$COLOR^W3CSS)'/>'"
   > 
     <m:out expr='$$^%W1DICT("NETPOSREPORT")' />
   </td>
   <td>&nbsp;|&nbsp;</td>

   <td onClick='ToNetTfkOvdReport()' class='hdtd'
     onMouseOver="this.style.color='blue'"
     onMouseOut="this.style.color='<m:out expr='$$MENUBO^W3CSS($$COLOR^W3CSS)'/>'"
   > 
     <m:out expr='$$^%W1DICT("NETTFKOVDREPORT")' />
   </td>
   <td>&nbsp;|&nbsp;</td>

   <td onClick='ToWhatNow()' class='hdtd'
     onMouseOver="this.style.color='blue'"
     onMouseOut="this.style.color='<m:out expr='$$MENUBO^W3CSS($$COLOR^W3CSS)'/>'"
   > 
     <m:out expr='$$^%W1DICT("WHATNOW")' />
   </td>
   <td>&nbsp;|&nbsp;</td>

   <td onClick='ToRestigoProtocol()' class='hdtd'
     onMouseOver="this.style.color='blue'"
     onMouseOut="this.style.color='<m:out expr='$$MENUBO^W3CSS($$COLOR^W3CSS)'/>'"
   > 
     <m:out expr='$$^%W1DICT("RSTGNETPROTOCOL")' />
   </td>
   <td>&nbsp;|&nbsp;</td>

   <td onClick='ToNetClockReport()' class='hdtd'
     onMouseOver="this.style.color='blue'"
     onMouseOut="this.style.color='<m:out expr='$$MENUBO^W3CSS($$COLOR^W3CSS)'/>'"
   > 
     <m:out expr='$$^%W1DICT("NETCLOCKREPORT")' />
   </td>
   <td>&nbsp;|&nbsp;</td>
<!--
   <td onClick='ToNetSlReport()' class='hdtd'
     onMouseOver="this.style.color='blue'"
     onMouseOut="this.style.color='<m:out expr='$$MENUBO^W3CSS($$COLOR^W3CSS)'/>'"
   > 
     <m:out expr='$$^%W1DICT("NETSLREPORT")' />
   </td>
   <td>&nbsp;|&nbsp;</td>
  -->

   <td onClick='ToDlvNoReport()' class='hdtd'
     onMouseOver="this.style.color='blue'"
     onMouseOut="this.style.color='<m:out expr='$$MENUBO^W3CSS($$COLOR^W3CSS)'/>'"
   > 
     <m:out expr='$$^%W1DICT("DLVNOREPORT")' />
   </td>

   <td>&nbsp;|&nbsp;</td>

   <td onClick='NetZicReport()' class='hdtd'
     onMouseOver="this.style.color='blue'"
     onMouseOut="this.style.color='<m:out expr='$$MENUBO^W3CSS($$COLOR^W3CSS)'/>'"
   > 
     <m:out expr='$$^%W1DICT("ZICUYSITEREPORT")' />
   </td>
   <td>&nbsp;|&nbsp;</td>

   <td onClick='NetZc4WbReport()' class='hdtd'
     onMouseOver="this.style.color='blue'"
     onMouseOut="this.style.color='<m:out expr='$$MENUBO^W3CSS($$COLOR^W3CSS)'/>'"
   > 
     <m:out expr='$$^%W1DICT("ZICUY4WBREPORT")' />
   </td>
   <td>&nbsp;|&nbsp;</td>

   <td onClick='TblMgr()' class='hdtd'
     onMouseOver="this.style.color='blue'"
     onMouseOut="this.style.color='<m:out expr='$$MENUBO^W3CSS($$COLOR^W3CSS)'/>'"
   > 
     <m:out expr='$$^%W1DICT("MGRTABLE")' />
   </td>
   <td>&nbsp;|&nbsp;</td>

   <td onClick='MgrAuth()' class='hdtd'
     onMouseOver="this.style.color='blue'"
     onMouseOut="this.style.color='<m:out expr='$$MENUBO^W3CSS($$COLOR^W3CSS)'/>'"
   > 
     <m:out expr='$$^%W1DICT("MGRAUTH")' />
   </td>

   <td>&nbsp;|&nbsp;</td>

   <td onClick='SendAgain()' class='hdtd'
     onMouseOver="this.style.color='blue'"
     onMouseOut="this.style.color='<m:out expr='$$MENUBO^W3CSS($$COLOR^W3CSS)'/>'"
   > 
     <m:out expr='$$^%W1DICT("SENDAGAIN")' />
   </td>
 </tr>
 <tr>

</table>
</div>
</m:session>
</body>
</html>


