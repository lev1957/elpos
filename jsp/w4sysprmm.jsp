
<html>
<!--  ----------- w4sysprmm.jsp ------------- -->      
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
<m:exec expr='S EEFROM="W4SYSPRMM" D ^W3CSS' /> 
<m:exec expr='S EEFROM="W4SYSPRMM" I +$G(MSD)=0 S MSD=$$GET^%W1PRM("MSD")' /> 
<m:exec expr='S EEFROM="W4SYSPRMM" I $G(%ARG("MSD")) D PUT^%W1PRM("MSD",%ARG("MSD"))' /> 

<script>

<%@ include file="w1procg.jsp" %>

function Do(to)
{
 DoJspLink(to,4)
}

function SvHrf()
{
 SaveBackHref("HRFB")
}

function CibusParameters()
{
 SvHrf()
 Do("wcsetup.jsp?JB="+GetJB())
}

function ValioCardParameters()
{
 SvHrf()
 Do("wvsetup.jsp?JB="+GetJB())
}

function TenbisParameters()
{
 SvHrf()
 Do("wtbinit.jsp?JB="+GetJB())
}

function MyCheckParameters()
{
 SaveBackHref("HRFPRMDEF")
 Do("w4prmdef.jsp?JB="+GetJB()+"&SCRN=WMCSETUP&HD=MYCHECKPARAMETERS&FIRST=1")
}

function BusinessLogicParameters()
{
 SaveBackHref("HRFPRMDEF")
 Do("w4prmdef.jsp?JB="+GetJB()+"&SCRN=WBPRM&HD=BUSINESSLOGICPARAMETERS&FIRST=1")
}

function BusinessLogicClubs()
{
 SaveBackHref("HRFBACK")
 Do("w4spx.jsp?JB="+GetJB()+"&GLOB=B1CLUB&FIRST=1")
}

function LkMoadlParameters()
{
 SaveBackHref("HRFPRMDEF")
 Do("w4prmdef.jsp?JB="+GetJB()+"&SCRN=WLPRM&HD=LKMPARAMETERS&FIRST=1")
}

function MultyPassParameters()
{
 SvHrf()
 Do("wmsetup.jsp?JB="+GetJB())
}

function CouponPhoneParameters()
{
 SaveBackHref("HRFPRMDEF")
 var to="w4prmdef.jsp?JB="+GetJB()+"&SCRN=W4COUPPH&HD=COUPPHPARAMETERS&FIRST=1"
 Do(to)
}

function BusinessParameters()
{
 SvHrf()
 Do("w4lkhprm.jsp?JB="+GetJB())
}

function HashavshevetParameters()
{
 SaveBackHref("HRFBACK")
 Do("w4prmhsv.jsp?JB="+GetJB())
}

function HsvDopParameters()
{
 SaveBackHref("HRFBACK")
 Do("w4prmhdp.jsp?JB="+GetJB())
}

function ZoomParameters()
{
 SvHrf()
 Do("w4zoomin.jsp?JB="+GetJB())
}

function RestoranParameters()
{
 SvHrf()
 Do("w4rstprm.jsp?JB="+GetJB())
}

function OldMlyParameters()
{
 SvHrf()
 Do("w4oldmlyprm.jsp?JB="+GetJB())
}

function SnOu1Prm()
{
 SaveBackHref("HRFPRMDEF")
 Do("w4prmdef.jsp?JB="+GetJB()+"&SCRN=W4SNOU1&HD=SNOU1")
}

function MrkManPrm()
{
 SaveBackHref("HRFPRMDEF")
 Do("w4prmdef.jsp?JB="+GetJB()+"&SCRN=W4MRKMAN&HD=MRKMANPRM")
}

function GapParameters()
{
 SaveBackHref("HRFPRMDEF")
 Do("w4prmdef.jsp?JB="+GetJB()+"&SCRN=W4GAPPRM&HD=GAPPARAMETERS&FIRST=1")
}

function RestigoParameters()
{
 SaveBackHref("HRFPRMDEF")
 Do("w4prmdef.jsp?JB="+GetJB()+"&SCRN=W4RSTGP&HD=RESTIGOPARAMETERS&FIRST=1")
}

function IBonParameters()
{
 SaveBackHref("HRFPRMDEF")
 Do("w4prmdef.jsp?JB="+GetJB()+"&SCRN=W4IBNPRM&HD=IBONPARAMETERS&FIRST=1")
}

function SndyParameters()
{
 SaveBackHref("HRFPRMDEF")
 Do("w4prmdef.jsp?JB="+GetJB()+"&SCRN=W4SNDY&HD=SNDYPARAMETERS&FIRST=1")
}

function It4WebParameters()
{
 SaveBackHref("HRFPRMDEF")
 Do("w4prmdef.jsp?JB="+GetJB()+"&SCRN=W4IT4WEB&HD=IT4WEBPARAMETERS&FIRST=1")
}

function TrickerParameters()
{
 SaveBackHref("HRFPRMDEF")
 Do("w4prmdef.jsp?JB="+GetJB()+"&SCRN=W4PRMTRC&HD=TRICKERPARAMETERS&FIRST=1")
}

function TeavonParameters()
{
 SaveBackHref("HRFPRMDEF")
 Do("w4prmdef.jsp?JB="+GetJB()+"&SCRN=W4PRMTV&HD=TVPARAMETERS&FIRST=1")
}

function ZstrParameters()
{
 SaveBackHref("HRFPRMDEF")
 Do("w4prmdef.jsp?JB="+GetJB()+"&SCRN=W4ZSTPRM&HD=ZSTRPARAMETERS&FIRST=1")
}

function HbMasParameters()
{
 SaveBackHref("HRFPRMDEF")
 Do("w4prmdef.jsp?JB="+GetJB()+"&SCRN=W4PRMHMS&HD=HBMASPARAMETERS&FIRST=1")
}

function DlvAppParameters()
{
 SaveBackHref("HRFPRMDEF")
 Do("w4prmdef.jsp?JB="+GetJB()+"&SCRN=W4PRMDA&HD=DAPARAMETERS&FIRST=1")
}

function MzSmParameters()
{
 SaveBackHref("HRFPRMDEF")
 Do("w4prmdef.jsp?JB="+GetJB()+"&SCRN=W4PRMZSM&HD=MZSMPARAMETERS&FIRST=1")
}

function KashCashParameters()
{
 SaveBackHref("HRFPRMDEF")
 Do("w4prmdef.jsp?JB="+GetJB()+"&SCRN=W4KSHCSH&HD=KSHCSHPARAMETERS&FIRST=1")
}

function ClickParameters()
{
 SaveBackHref("HRFPRMDEF")
 Do("w4prmdef.jsp?JB="+GetJB()+"&SCRN=W4PRMCLI&HD=CLICKPARAMETERS&FIRST=1")
}

function Back(opt)
{
 if ( BackHref("HRFB") ) return
 Do("w4service.jsp?JB="+GetJB())
}

function OnLoad()
{
}


</script>

</head>

<body class="bodybg" onLoad="OnLoad()" >

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

 <m:if expr='+$$NEWMENU^W4PRM=0'>
   <m:exec expr='D ^%W1HD("INTERFACEPARAMETERS")' />
   <m:exec expr='D ^%W1WEBMN("SYSPRMM")' />
  </m:if>

  <m:if expr='+$$NEWMENU^W4PRM'>
   <m:exec expr='D ^%W1WEBMN("SYSPRMM^INTERFACEPARAMETERS")' />
  </m:if>

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

</m:session>


</body> 
</html>


















































































