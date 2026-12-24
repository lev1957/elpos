
<html>
<!--  ----------- w4prot.jsp ------------- -->      
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<title>Back office</title>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG' /> 
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4PROT")' />
</m:if>

<m:exec expr='D ^W3CSS I +$G(MSD)=0 S MSD=$$GET^%W1PRM("MSD")' /> 
<m:exec expr='I $G(%ARG("MSD")) D PUT^%W1PRM("MSD",%ARG("MSD"))' /> 

<script>

<%@ include file="w1procg.jsp" %>

function SvHrf()
{
 SaveBackHref("HRFB")
}

function RcvItProtocol()
{
 SvHrf()
 var to="w3askitprot.jsp?JB="+GetJB()+"&PROT=1&FIRST=1"
 DoJspLink(to)
}

function RstgProt()
{
  SvHrf()
  var to="w4rstgprtcl.jsp?JB="+GetJB()+"&FIRST=1"
  DoJspLink(to)
}

function ZstrProt()
{
  SvHrf()
  var to="w4zstrpr.jsp?JB="+GetJB()+"&FIRST=1"
  DoJspLink(to)
}

function SendItems2Cibus()
{
 var prm="SendItems2Cibus"
 var yes=confirm(Txt4Msg("AREYOUSURESENDITEMS2WEB"))
 if ( !yes ) return

 var a=<m:serverExec expr='N A S PRM=$$^W4PRMSRV(PRM) D ^W4CIBPRT W 1' varName='PRM' varValue='prm' /> 
 a=Trim(a)
 MsgA("DONE")
}

function Snd2CibProt()
{
  SvHrf()
  var to="w4cibprtcl.jsp?JB="+GetJB()+"&FIRST=1"
  DoJspLink(to)
}

function TeavProt()
{
  SvHrf()
  var to="w4tvprot.jsp?JB="+GetJB()+"&FIRST=1"
  DoJspLink(to)
}

function MzSmProt()
{
  SvHrf()
  var to="w4tvprot.jsp?JB="+GetJB()+"&MZSM=1&FIRST=1"
  DoJspLink(to)
}

function DAProt()
{
  SvHrf()
  var to="w4daprot.jsp?JB="+GetJB()+"&FIRST=1"
  DoJspLink(to)
}

function TrickerProt()
{
  SvHrf()
  var to="w4trcprot.jsp?JB="+GetJB()+"&FIRST=1"
  DoJspLink(to)
}

function ZicProt()
{
  SvHrf()
  var to="w4zicprot.jsp?JB="+GetJB()+"&GLPROT=W4ZICPR&NMPROT=ZICPROT&FIRST=1"
  DoJspLink(to)
}

function StageProt()
{
  SvHrf()
  var to="w4zicprot.jsp?JB="+GetJB()+"&GLPROT=W4STGPR&NMPROT=STAGEPROT&FIRST=1"
  //alert("StageProt.to="+to)
  DoJspLink(to)
}

function EmvnProt()
{
  SvHrf()
  var to="w4emvnprot.jsp?JB="+GetJB()+"&FIRST=1"
  DoJspLink(to)
}

function HbMasProt()
{
  SvHrf()
  var to="w4hbmasprot.jsp?JB="+GetJB()+"&FIRST=1"
  DoJspLink(to)
}

function RstgEmpProt()
{
  SvHrf()
  var to="w4rstgpw.jsp?JB="+GetJB()+"&FIRST=1"
  DoJspLink(to)
}

function PwrProt()
{
  SvHrf()
  var to="w4pwrprot.jsp?JB="+GetJB()+"&FIRST=1"
  DoJspLink(to)
}

function CurlProt()
{
  SvHrf()
  var to="w4curlprot.jsp?JB="+GetJB()+"&FIRST=1"
  DoJspLink(to)
}

function SendMailProtocol()
{
 SvHrf()
 DoJspLink("w4mailprtcl.jsp?JB="+GetJB()+"&FIRST=1")
}

function ChangePriceProtocol()
{
 var prm="w4mitems.ChangePriceProtocol"
 var a=<m:serverExec expr='W $D(@$$GL^W4PARMH)' varName='PRM' varValue='prm' />

 if ( +a < 10 )
 {
  var yes=confirm(Txt4Msg("CRITPROT"))
  if ( !yes ) return

  var a=<m:serverExec expr='D PUT^%W1PRM("CHITPROT",0) J ^W4CRITMH(JB) W 1' varName='PRM' varValue='prm' />
  GetId("divwork",parent).style.top="10px"
  GetId("divwork",parent).style.width="90%"
  GetId("divwork",parent).style.left="5%"
  GetId("divwork",parent).style.visibility="visible"
  CompReport("CHITPROT","0",parent)
  return
 }

 var win=self
 <m:if expr='$$NEWMENU^W4PRM'>
  win=parent
 </m:if> 

 PutHrf("HRFB-S",HrefWithoutFirst(win))
 PutHrf("REPBACK-S",HrefWithoutFirst(win))
 var to="w4rep.jsp?JB="+GetJB()+"&REPN=W4PARMH&PROG=W4PARMH&FIRST=1"
 SubMenu3(to)
}

function MvTbProtocol()
{
 SvHrf()
 var to="w4mvtbp.jsp?JB="+GetJB()+"&DT=<m:out expr='$$^W4DZ'/>&FIRST=1&PROT=1"
 DoJspLink(to)
}

function ChangeOrdTimeProt()
{
  SvHrf()
  var to="w4timpr.jsp?JB="+GetJB()+"&FIRST=1"

  DoJspLink(to)
}

function ChangeOrdRcvrProt()
{
  SvHrf()
  var to="w4mkbpr.jsp?JB="+GetJB()+"&FIRST=1"

  DoJspLink(to)
}

function ProtSl()
{
  SvHrf()
  var to="w4protsl.jsp?JB="+GetJB()+"&FIRST=1"
  DoJspLink(to)
}

function Back(opt)
{
 if ( BackHref("HRFB") ) return
}

function OnLoad()
{
}


</script>

</head>

<body onLoad="OnLoad()" >

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

 <m:exec expr='D ^%W1WEBMN("PROT^PROTOCOLS")' />
</m:session>

</body> 
</html>


















































































