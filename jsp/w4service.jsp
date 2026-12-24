
<html>
<!--  ----------- w4service.jsp ------------- -->      
<head>
<title>Service Programms</title>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S EEFROM="W4SERVICE" D ^%W1ARG' /> 
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4SERVICE")' />
</m:if>

<m:exec expr='I +$G(MSD)=0 S MSD=$$GET^%W1PRM("MSD")' /> 
<m:exec expr='I $G(%ARG("MSD")) D PUT^%W1PRM("MSD",%ARG("MSD"))' /> 
<m:exec expr='I $G(%ARG("PRSNLSET"))=0 D KILL^%W1PRM("PRSNLSET")' /> 
<m:exec expr='D ^W3CSS' /> 

<script>

<%@ include file="w1procg.jsp" %>

function SystemParameters()
{
 /*
 <m:if expr='$$^W4LVL("BO","SERVICEPROGRAMMS")<3&(+$$US23^W4LVL=0)'>
  ShowPsw('3')
  return
 </m:if>
*/
 SubMenu3("w4sysprm.jsp?JB="+GetJB())
}

function DeletePrintFile()
{
 var prm="w4service.DeletePrintFile"
 var a=<m:serverExec expr='D DELPRNFL^W4SERV W 1' varName='PRM' varValue='prm' />
 MsgI("DONE")
 PrsnlBack()
}

function LoadPrintProgramms()
{
 var prm="w4service.LoadPrintProgramms"
 MsgI("WAIT","","","","","","","0")
 var a=<m:serverExec expr='D ^W4RLD W 1' varName='PRM' varValue='prm' />
 MsgI("DONE")
 PrsnlBack()
}

function CheckPrinters()
{
 var prm="w4service.CheckPrinters"
 MsgI("WAIT")
 var a=<m:serverExec expr='D CHECKPRN^W4SERV W 1' varName='PRM' varValue='prm' />
 MsgI("DONE")
 PrsnlBack()
}

function ScanerTest()
{
 SaveBackHref("HRFB")
 var to="w1bdika.jsp?JB="+GetJB()
 DoJspLink(to)
}

function ShowPsw(lvl)
{
 noIfrHide=0;
 var fr=document.getElementById("ifr")
 var to="w4chkpsw.jsp?JB="+GetJB()+"&LVL="+lvl
 fr.src=to
 //alert("src="+fr.src)
 fr.style.left="400px"
 fr.style.width="<m:out expr='$$^W4KF(400)' />px"
 fr.style.height="<m:out expr='$$^W4KF(520)' />px"
 fr.style.top="<m:out expr='$$^W4KF(60)' />px"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function PswOk(lvl)
{
 if ( lvl == 'TIKYAD' )
 {
   DoJspLink("w4rpr.jsp?JB="+GetJB())
 }

 if ( lvl == '3' )
 {
  DoJspLink("w4sysprm.jsp?JB="+GetJB())
 }

}

function EraseTable()
{
 noIfrHide=0;
 var fr=document.getElementById("ifr")

 var to="w4kb.jsp?JB="+GetJB()+"&HEAD=ERSTBL&MAXL=3"

 fr.src=to
 //alert("src="+fr.src)
 fr.style.left="400px"

 <m:if expr='$$NEWMENU^W4PRM&(+$$PRSNLSET^%W1WEBMN=0)'>
 fr.style.left=0
 </m:if>

 fr.style.width="<m:out expr='$$^W4KF(280)' />px"
 fr.style.height="<m:out expr='$$^W4KF(550)' />px"
 fr.style.top="<m:out expr='$$^W4KF(60)' />px"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function ChangePasswordShva()
{
 SaveBackHref("HRFB")
 DoJspLink("w4shvpsw.jsp?JB="+GetJB())
}

function DefShvaParameters()
{
  SaveBackHref("HRFPRMDEF")
  to="w4prmdef.jsp?JB="+GetJB()+"&SCRN=W4PRMEMV&HD=DEFSHVAPARAMETERS&FIRST=1"

  DoJspLink(to)
}

function CreateShvaTerm()
{
 var prm="w4service.CreateShvaTerm"
 MsgI("WAIT")
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$CREATE^W4POSEMV' varName='PRM' varValue='prm' />
 a=Trim(a)
 if ( a == "0" )
 {
   MsgI("DONE")
   return
 }

 MsgI("ERROR "+a)
 PrsnlBack()
}

function ShvaEmvInit()
{
 var prm="w4service.ShvaEmvInit"
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$INIT^W4POSEMV' varName='PRM' varValue='prm' />
 MsgI(a)
 PrsnlBack()
}

function PosEmvTable()
{
 SaveBackHref("HRFB")
 DoJspLink("w4posemv.jsp?JB="+GetJB())
}

function CrShvKod()
{
 var prm="w4service.CrShvKod"
 var a=<m:serverExec expr='D ^W4CRKOD W 1' varName='PRM' varValue='prm' />
 MsgI("DONE")
 PrsnlBack()
}

function WorkTimeRepair()
{
 ShowPsw('TIKYAD')
}

function HoweverPainting()
{
  SaveBackHref("HRFSRV")
  to="w4crulam.jsp?JB="+GetJB()+"&FIRST=1"
  DoJspLink(to)
}

function MapParameters()
{
 SaveBackHref("HRFBACK")
 to="w4sp.jsp?JB="+GetJB()+"&GLOB=W4MAPPRM&SCR=W4MAPPRM&FIRST=1"
 DoJspLink(to)
}

function PolygonPainting()
{
  SaveBackHref("HRFSRV")
  to="w4crplgn.jsp?JB="+GetJB()+"&FUNC=SHOW&FIRST=1"
  DoJspLink(to)
}

function CreatePrinterConfigurations()
{
  SaveBackHref("HRFSRV")
  var to="w4prmmdp.jsp?JB="+GetJB()+"&FIRST=1"
  DoJspLink(to)
}

function GetShvaParam()
{
  MsgI("GETSHVAPARAMETERS")
  var prm="w4opt.GetShvaParam"
  var a=<m:serverExec expr='W $$GETPARAM^W4OPT' varName='PRM' varValue='prm' />
   a=Trim(a)
   var msg
   MsgI(a)

   PrsnlBack()
 }

function SndOut()
{
  SaveBackHref("HRFSRV")
  to="w4sndout.jsp?JB="+GetJB()+"&FIRST=1"
  DoJspLink(to)
}

function MnyRep()
{
 SaveBackHref("HRFB")
 DoJspLink("w4mnyrep.jsp?JB="+GetJB()+"&FIRST=1")
}

function SendZMail()
{
 SaveBackHref("HRFM")
 DoJspLink("w4mailz.jsp?JB="+GetJB()+"&FIRST=1")
}

function SetPersonalArea()
{
  SaveBackHref("HRFSRV")
  var to="w4bo.jsp?JB="+GetJB()+"&FIRST=1&PRSNLSET=1"
  DoJspLink(to)
}

function DateTimeRepair()
{
  SaveBackHref("HRFSRV")
  var to="w4datetime.jsp?JB="+GetJB()+"&FIRST=1"
  DoJspLink(to)
}

function Snd2SrvAgain()
{
 do
 {
  var dat=prompt(Txt4Msg("DATE"))
  //console.log("Snd2SrvAgain.dat0="+dat)
  dat=dat.replace(/[./]/g,"")
  //console.log("dat1="+dat)
  if ( dat == "" ) return
  var dat1=ParseTxt(dat,"-",1,1)
 } while (!/^\d{6}$/.test(dat1))

 MsgI("WAIT")
 setTimeout("Snd2SrvAgain1('"+dat+"')",500)
}

function Snd2SrvAgain1(dat)
{
 //alert("Snd2SrvAgain1.dat="+dat)
 var prm="w4service.Snd2SrvAgain1;"+dat 
 //alert("dat="+dat)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D SNDGAP^W4ZACT(PRM) W 1' varName='PRM' varValue='prm' />
 MsgA("DONE")
}

function CibMvcParameters()
{
  SaveBackHref("HRFPRMDEF")
  var to="w4prmdef.jsp?JB="+GetJB()+"&SCRN=W4PRMCMV&HD=DEFCIBMVCPARAMETERS&FIRST=1"

  DoJspLink(to)
}

function ChangePriceGr()
{
  SaveBackHref("HRFB")
  var to="w4chnprc.jsp?JB="+GetJB()

  DoJspLink(to)
}

function ChangeOrdTimeProt()
{
  SaveBackHref("HRFB")
  var to="w4timpr.jsp?JB="+GetJB()+"&FIRST=1"

  DoJspLink(to)
}

function ChangeOrdRcvrProt()
{
  SaveBackHref("HRFB")
  var to="w4mkbpr.jsp?JB="+GetJB()+"&FIRST=1"

  DoJspLink(to)
}

function Back(opt)
{
 <%@ include file="w4prsmnback.jsp" %>

 DoJspLink("w4bo.jsp?JB="+GetJB())
}

function OnLoad()
{
 <%@ include file="w4prsmndo.jsp" %>
}


</script>

</head>

<body class="bodybg" onLoad="OnLoad()" >
<iframe name="cwindow" id="ifr" class="ifr"></iframe>

 <m:if expr='+$$NEWMENU^W4PRM=0'>
   <m:exec expr='D ^%W1HD("SERVICEPROGRAMMS")' />
   <m:exec expr='D ^%W1WEBMN("SERV")' />
  </m:if>

  <m:if expr='+$$NEWMENU^W4PRM'>
   <m:exec expr='D ^%W1WEBMN("SERV^SERVICEPROGRAMMS")' />
  </m:if>

 <iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
 <iframe name="cwindow" id="ifr" class="ifr"></iframe>

</m:session>

</body> 
</html>


















































































