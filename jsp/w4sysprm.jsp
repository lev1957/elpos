
<html>
<!--  ----------- w4sysprm.jsp ------------- -->      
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
<m:exec expr='S EEFROM="W4SYSPRM" D ^W3CSS' /> 
<m:exec expr='S EEFROM="W4SYSPRM" I +$G(MSD)=0 S MSD=$$GET^%W1PRM("MSD")' /> 
<m:exec expr='S EEFROM="W4SYSPRM" I $G(%ARG("MSD")) D PUT^%W1PRM("MSD",%ARG("MSD"))' /> 

<script>

<%@ include file="w1procg.jsp" %>

function Do(to)
{
  DoJspLink(to,3)
}

function SvDef()
{
 SaveBackHref("HRFPRMDEF")
}

function KitchenPrintersDefinition()
{
 SaveBackHref("HRFB")
 Do("w4sp.jsp?JB="+GetJB()+"&GLOB=W4MDP&SCR=W4MDP&FIRST=1")
}

function AllParametersList()
{
 SvHrf()
 var to="w4prmall.jsp?JB="+GetJB()+"&FIRST=1"
 Do(to)
}

function BonWndParameters()
{
 SvDef()
 var to="w4prmdef.jsp?JB="+GetJB()+"&SCRN=W4PRMBON&HD=BONWNDPARAMETERS&FIRST=1"
 Do(to)
}

function SvHrf()
{
 SaveBackHref("HRFB")
}

function DispathPrinterDefinition()
{
 SvHrf()
 Do("w4mdpmsl.jsp?JB="+GetJB()+"&FIRST=1")
}

function InternetPrinterDefinition()
{
 SvHrf()
 Do("w4mdpmsl.jsp?JB="+GetJB()+"&INTERNET=1&FIRST=1")
}

function BarCodePrinterDefinition()
{
 SvHrf()
 Do("w4mdpmsl.jsp?JB="+GetJB()+"&BCPRINT=1&FIRST=1")
}

function WorkersPasswords()
{
 SaveBackHref("HRFB")
 Do("w4sp.jsp?JB="+GetJB()+"&SCR=W4PSWDRG&GLOB=NAME&NODEL=1&FIRST=1")
}

function MenuPasswordLevels()
{
 SaveBackHref("HRFB")
 Do("w4sp.jsp?JB="+GetJB()+"&GLOB=TMP&SCR=W4MNSIS&NODEL=1&FIRST=1")
}

function ShowScreenParameters()
{
 SvDef()
 Do("w4prmdef.jsp?JB="+GetJB()+"&SCRN=W4PRMHZG&HD=SHOWSCREENPARAMETERS&FIRST=1&SEARCH=1")
}

function GeneralParameters()
{
 SvHrf()
 //Do("w4prmdef.jsp?JB="+GetJB()+"&SCRN=W4PRMGEN&HD=GENERALPARAMETERS&FIRST=1&SEARCH=1")
 Do("w4tab.jsp?JB="+GetJB()+"&MENU=W4PRMGN&TAB=1&FIRST=1")
}

function MailParameters()
{
 SvDef()
 Do("w4prmdef.jsp?JB="+GetJB()+"&SCRN=W4PRMAIL&HD=MAILPARAMETERS&FIRST=1")
}

function ClockParameters()
{
 SvDef()
 Do("w4prmdef.jsp?JB="+GetJB()+"&SCRN=W4PRMCLK&HD=CLOCKPARAMETERS&FIRST=1")
}

function RestParameters()
{
 SvDef()
 Do("w4prmdef.jsp?JB="+GetJB()+"&SCRN=W4PRMMSD&HD=RESTAURANTPARAMETERS&FIRST=1&SEARCH=1")
}

function DeliveryParameters()
{
 SvDef()
 Do("w4prmdef.jsp?JB="+GetJB()+"&SCRN=W4PRMMSL&HD=DELIVERYPARAMETERS&FIRST=1&SEARCH=1")
}

function MapParameters()
{
 SvDef()
 Do("w4prmdef.jsp?JB="+GetJB()+"&SCRN=W4PRMMAP&HD=MAPPARAMETERS&FIRST=1")
}

function AdminParameters()
{
 CallIfr("w4chkpsw.jsp?JB="+GetJB()+"&LVL=ADMINPSW","ifr","","","<m:out expr='$$^W4KF(300,2)'/>","<m:out expr='$$^W4KF(520,1)' />")
}

function Shell()
{
 CallIfr("w4chkpsw.jsp?JB="+GetJB()+"&LVL=SHELL","ifr","","","<m:out expr='$$^W4KF(300,2)'/>","<m:out expr='$$^W4KF(520,1)' />")
}

function AccountPrintersDefinition()
{
 SaveBackHref("HRFB")
 var scr="W4MDPH"
 <m:if expr='$$SUPER^W3PRM' >
  scr="W4MDPH1"
 </m:if>
 Do("w4sp.jsp?JB="+GetJB()+"&GLOB=W4MDPH&SCR="+scr+"&FIRST=1")
}

function PasswordsDefinition()
{
 SvHrf()
 Do("w4sisdef.jsp?JB="+GetJB())
}

function WorkClockDefinition()
{
 SvDef()
 //Do("w4levin.jsp?JB="+GetJB())
 Do("w4prmdef.jsp?JB="+GetJB()+"&SCRN=W4LEVIN&HD=WORKCLOCKDEFINITION&FIRST=1")
}

function LimitHoursDefinition()
{
 SvDef()
 Do("w4prmdef.jsp?JB="+GetJB()+"&SCRN=W4LMTHR&HD=LIMITHOURSDEFINITION&FIRST=1")
}

function MyAddress()
{
 MsgA("MYADDRESSIS","<m:out expr='%REM' />")
}

function DevicesDefinition()
{
 SaveBackHref("HRFB")
 Do("w4sp.jsp?JB="+GetJB()+"&SCR=W4DEV&GLOB=[W4MAIN]TMPDEV&FIRST=1&SEARCH=1")
}

function PrintParametersDefinition()
{
 SvHrf()
 //Do("w4prmpc.jsp?JB="+GetJB()+"&SEARCH=1")
 Do("w4tab.jsp?JB="+GetJB()+"&MENU=W4PRMPC&TAB=1")
}

function ManyReportParametersDefinition()
{
 SvHrf()
 Do("w4prmd.jsp?JB="+GetJB()+"&SEARCH=1&FIRST=1")
}

function DownHeaderDefinition()
{
 SvHrf()
 Do("w4kotd.jsp?JB="+GetJB())
}

function BusinessParameters()
{
 SvHrf()
 Do("w4lkhprm.jsp?JB="+GetJB())
}

function BusinessWorkTime()
{
 SvHrf()
 Do("w4resttime.jsp?JB="+GetJB())
}

function MasefonParameters()
{
 SvHrf()
 Do("w4prmmsf.jsp?JB="+GetJB())
}

function InterfaceParameters()
{
 CallIfr("w4chkpsw.jsp?JB="+GetJB()+"&LVL=INTRFPSW","ifr","","","<m:out expr='$$^W4KF(300,2)'/>","<m:out expr='$$^W4KF(520,1)' />")
 return

 SvHrf()
 SubMenu4("w4sysprmm.jsp?JB="+GetJB())
}

function GCoupParameters()
{
 SvDef()
 Do("w4prmdef.jsp?JB="+GetJB()+"&SCRN=W4PRMTLM&HD=GCOUPPARAMETERS&FIRST=1")
}

function WebParameters()
{
 SvHrf()
 Do("w4prmweb.jsp?JB="+GetJB()+"&FIRST=1")
}

function KioskParameters()
{
 SaveScrollY()
 SaveBackHref("HRFTB")
 Do("w6prm.jsp?JB="+GetJB()+"&FIRST=1")
}

function ZagParameters()
{
 SaveScrollY()
 SaveBackHref("HRFB")
 Do("w4prmpics.jsp?JB="+GetJB()+"&FIRST=1")
}

function PswOk(lvl)
{
 //alert("LVL="+lvl) 
 SaveScrollY()

 if ( lvl == "ADMINPSW" )
 {
  SvDef()
  Do("w4prmdef.jsp?JB="+GetJB()+"&SCRN=W4PRMADM&HD=ADMINPARAMETERS&FIRST=1")
  return
 }

 if ( lvl == "SHELL" )
 {
  SaveBackHref("HRFB")
  Do("w1shell.jsp?JB="+GetJB())
  return
 }

 if ( lvl == "INTRFPSW" )
 {
  SvHrf()
  SubMenu4("w4sysprmm.jsp?JB="+GetJB())
  return
 }

 Do("w4rpr.jsp?JB="+GetJB())
}

function DateTimeRepair()
{
  SaveScrollY()
  SaveBackHref("HRFB")
  to="w4datetime.jsp?JB="+GetJB()+"&FIRST=1"
  Do(to)
}

function Back(opt)
{
 if ( BackHref("HRFSRV") ) return
 Do("w4service.jsp?JB="+GetJB())
}

function OnLoad()
{
 SetScrollY("MENUSYSPRM")
 <%@ include file="w4prsmndo.jsp" %>
}


</script>

</head>

<body class="bodybg" onLoad="OnLoad()" >

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

 <m:if expr='+$$NEWMENU^W4PRM=0'>
   <m:exec expr='D ^%W1HD("SYSTEMPARAMETERS")' />
   <m:exec expr='D ^%W1WEBMN("SYSPRM")' />
  </m:if>

  <m:if expr='+$$NEWMENU^W4PRM'>
   <m:exec expr='D ^%W1WEBMN("SYSPRM^SYSTEMPARAMETERS")' />
  </m:if>

</m:session>

</body> 
</html>


















































































