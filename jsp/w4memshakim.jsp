
<html>
<!--  ----------- w4memshakim.jsp ------------- -->      
<head>
<title>Queries And Reports</title>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S EEFROM="W4SYSPRM" D ^%W1ARG' /> 
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4SYSPRM")' />
</m:if>

<m:exec expr='D ^W3CSS I +$G(MSD)=0 S MSD=$$GET^%W1PRM("MSD")' /> 
<m:exec expr='I $G(%ARG("MSD")) D PUT^%W1PRM("MSD",%ARG("MSD"))' /> 

<script>

<%@ include file="w1procg.jsp" %>

function SvHrf()
{
 SaveBackHref("HRFB")
}

function FileForTaxes()
{
 DoJspLink("w4opf.jsp?JB="+GetJB()+"&MSD=<m:out expr='$G(MSD)' />&FIRST=1")
}

function FileForHashavshevet()
{
 DoJspLink("w4hsv.jsp?JB="+GetJB()+"&MSD=<m:out expr='$G(MSD)' />&FIRST=1")
}

function FileForZoom()
{
 DoJspLink("w4zoom.jsp?JB="+GetJB()+"&MSD=<m:out expr='$G(MSD)' />&FIRST=1")
}

function FileForGap()
{
 DoJspLink("w4gap.jsp?JB="+GetJB()+"&MSD=<m:out expr='$G(MSD)' />&FIRST=1")
}

function SndOut()
{
  SvHrf()
  var to="w4sndout.jsp?JB="+GetJB()+"&FIRST=1"
  DoJspLink(to)
}

function SnOu1()
{
  SvHrf()
  var to="w4snou1.jsp?JB="+GetJB()+"&FIRST=1"
  DoJspLink(to)
}

function SndMrkMan()
{
  SvHrf()
  var to="w4mrkman.jsp?JB="+GetJB()+"&FIRST=1"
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

function Send2Bzbra(vm)
{
 if ( typeof vm == 'undefined' ) vm=""

 SvHrf()
 var prm="Send2Bzbra;"+vm
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D ^W4BZBRA(PRM) W 1' varName='PRM' varValue='prm' />
 MsgI("DONE")
}

function Send2Dlv()
{
 if ( typeof vm == 'undefined' ) vm=""

 SvHrf()
 var to="w4snd2dlv.jsp?JB="+GetJB()+"&FIRST=1"
 DoJspLink(to)
}

<%@ include file="w4it4web.jsp" %>

function Back(opt)
{
 if ( BackHref("HRFB") ) return
 //DoJspLink("w4bo.jsp?JB="+GetJB())
}

function IBonProt()
{
  SvHrf()
  var to="w4protibon.jsp?JB="+GetJB()+"&FIRST=1"
  DoJspLink(to)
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
   <m:exec expr='D ^%W1HD("MEMSHAKIM")' />
   <m:exec expr='D ^%W1WEBMN("MEMSHAKIM")' />
  </m:if>

  <m:if expr='+$$NEWMENU^W4PRM'>
   <m:exec expr='D ^%W1WEBMN("MEMSHAKIM^MEMSHAKIM")' />
  </m:if>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
 <iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

</m:session>


</body> 
</html>


















































































