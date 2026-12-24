<html>
<!--  ----------- w4hzgmlz.jsp ------------- -->      
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>

<m:session namespace="USER">

<m:exec expr='S EEFROM="W4HZGMLZ" S JBOLD=$G(JB) D ^%W1ARG K:$G(%ARG("NEW")) JB,%ARG("JB")' />

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4ORD")' />
</m:if>

<m:exec expr='D IN^W4HZGMLZ,INIT^W4HZGMLZ,^W4CSS D:+$G(%ARG("KIOSKNAME"))=0&$$W6SCR^W4HZGMLZ KILL^%W1PRM("LNG")' />

<%@ include file="w1jbarg.jsp" %>

<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="w4proc.jsp" %>
<%@ include file="w4digit.jsp" %>
<%@ include file="w4showtable.jsp" %>


function English(eng)
{
 if ( typeof eng == "undefined" ) eng=""
 var hrf=self.location.href 
 hrf=HrefWithoutPrmS(hrf,"&ENG")
 hrf=hrf+"&ENG="+eng
 var prm='w5hzprt.English;'+eng
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("LNG",$S(PRM:"E",1:"H")) W 1' varName='PRM' varValue='prm' /> 
 //alert("a="+a)
 self.location.replace(hrf)
 parent.tfr.location.reload()
}

function TryAgain()
{
  self.location.reload()
}

function OnKeyPress(ev)
{
 var vl=ev.keyCode
 if ( vl == null || vl == undefined || vl == 0 ) vl=ev.which
 if ( vl == null || vl == undefined ) return

 if ( EnterPressed(vl) ) { Sbm() ; return }
}

function GetTblGr()
{
 return GetId('TblGr') 
}

function GetTblFn()
{
 return GetId('TblFnc') 
}

function GetTblBd()
{
 return GetId('TblBody') 
}

function DoTrnCA()
{
    var hrf=self.location.href
    PutHrf("HRFB-S",hrf)
    var to="w4crtrm.jsp?JB="+GetJB()+"&FIRST=1&ASKCOPY=2"
    self.location.replace(to)
}

function ContinueWork()
{ 
    var prm="w4hzgmlz.ContinueWork"
    var a=<m:serverExec expr='W $$SETISHUR^W4HZGMLZ' varName='PRM' varValue='prm' />
    setCookie("PSW"+GetJB(),"CNTN")
    ShowPsw('2')
    return
}

function ShowPsw(lvl)
{
 //alert("ShowPsw")
 if ( typeof lvl == 'undefined' ) lvl='2'

 noIfrHide=0;
 var fr=document.getElementById("ifr")
 var to="w4chkpsw.jsp?JB="+GetJB()+"&LVL="+lvl+"&WIDTH=<m:out expr='$S($$^W4TABLET=1:75,1:80)' />"
 fr.src=to
 //alert("src="+fr.src)
 fr.style.left="40%"

 <m:if expr='$$^W4SMALL' >
 fr.style.left="7%"
 </m:if>

 <m:if expr='$$1700^W4WDSCR' >
 fr.style.left="45%"
 </m:if>

 fr.style.width="<m:out expr='$$^W4KF(330,1)'/>px"
 fr.style.height="<m:out expr='$$^W4KF(570,1)'/>px"
 fr.style.top="<m:out expr='$$^W4KF($S($$^W4TABLET=1:50,1:110))'/>px"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function ChoiceMgr()
{
 var lvl='<m:out expr='$$DRGMNL^W4PRM' />' 
 setCookie("PSW"+GetJB(),"MGR")
 ShowPsw(lvl)
}

function PswOk()
{
 var psw=getCookie("PSW"+GetJB())
 setCookie("PSW"+GetJB(),"",0)

 if ( psw !== null && psw !== undefined )
 {
  if ( psw == 'DMN')
  {
   DmnReport1()
   return
  }

  if ( psw == 'CNTN')
  {
   self.location.reload() ;
   return
  }

  if ( psw == 'MGR')
  {
   ShowTable('<m:out expr='$G(@$$^W4PRM@("PSW"))' />')
   return
  }

  if ( psw == 'MLY' )
  {
   var hrf=self.location.href
   PutHrf("HRFMLY",hrf)
   var to="w4suppl.jsp?JB="+GetJB()+"&OPENMENU=ALL"
   self.location.replace(to)
   return
  }

  if ( psw == 'MLYIT' )
  {
   var hrf=self.location.href
   PutHrf("HRFB-S",hrf)
   var to="w4mlprt.jsp?JB="+GetJB()+"&FIRST=1&YASHAR=1"
   self.location.replace(to)
   return
  }
 }
 
}

function Ready()
{
  GetId("resmsg").innerHTML="WAITING ..."
  var prm="w4bio.Ready;WORKNUMBER"
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("VZ",PRM) N A S A=$$GET^W4BIO S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
  a=Trim(a)
  if ( a== "<PUSTO>" ) a=""
  //alert("a="+a) 
  if ( isNaN(a) )
  {
    MsgI(a)
    return
  }

  GetId("rkvid").value=a
  Sbm()
  return
}

function MgrReady()
{
  GetId("resmsg").innerHTML="WAITING ..."
  var prm="w4bio.Ready;WORKNUMBER"
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("VZ",PRM) N A S A=$$GET^W4BIO S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
  a=Trim(a)
  if ( a== "<PUSTO>" ) a=""
  //alert("a="+a) 
  if ( isNaN(a) )
  {
    MsgI(a)
    return
  }

  GetId("rkvid").value=a

  var prm="MgrReady;"+a
  //alert("prm="+prm)
  var drg=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$DRG^W4HZGMLZ(PRM)' varName='PRM' varValue='prm' />
  drg=Trim(drg)
  //alert("drg="+drg)

  if ( +drg < 2 )
  {
    MsgI("PSWLEVELWRONG")
    return
  }

  ShowTable('<m:out expr='$G(@$$^W4PRM@("PSW"))' />')

  return
} 


function ChoiceWaiter(Nom,I,J)
{
 <m:if expr='$$^W4DLVCSR' >
  /*
  <m:if expr='$$CALLCENTER^W4PRM=1'>
   PutHrf("HRFOP",HrefWithoutFirst(self) )
   var to="w5msd.jsp?JB=<m:out expr='+$G(JB)' />&FIRST=1&MKBL="+Nom+"&CALLCENTER=1"
   <m:if expr='$$MSDR^W4PRM' >
    to=to+"&MSDR=<m:out expr='$$MSDR^W4PRM' />"
   </m:if>
   self.location.replace(to)
   return
  </m:if>   // CC-1 
  */

  <m:if expr='+$$GETP^%W1PRM("MMCC")'>
   PutHrf("HRFEX",HrefWithoutFirst(self) )
   var to="w3msd.jsp?JB=<m:out expr='+$G(JB)' />&FIRST=1&MKBL="+Nom+"&CALLCENTER=.5"
   <m:if expr='$$MSDR^W4PRM' >
    to=to+"&MSDR=<m:out expr='$$MSDR^W4PRM' />"
   </m:if>
   self.location.replace(to)
   return
  </m:if>

  <m:if expr='$$CALLCENTER^W4PRM=2'>
   //alert('2')
   PutHrf("HRFOP",HrefWithoutFirst(self) )
   var to="w4msdlst.jsp?JB=<m:out expr='+$G(JB)' />&FIRST=1&MKBL="+Nom+"&CALLCENTER=2"
   <m:if expr='$$MSDR^W4PRM' >
    to=to+"&MSDR=<m:out expr='$$MSDR^W4PRM' />"
   </m:if>
   self.location.replace(to)
   return
  </m:if> // CC2
 </m:if> // W4DLVCSR

  //alert("Nom="+Nom)
  var prm="w4hzgmlz.ChoiceWaiter;"+Nom 
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) S ORD=$$^W4CHNWTR D:ORD>0 PUT^W4HZMST(ORD,"MKBL",PRM),KILL^W4CHNWTR W +ORD' varName='PRM' varValue='prm' />
  a=Trim(a)
  if ( +a > 0 )
  {
   self.location.replace("w4ordvw.jsp?JB="+GetJB()+"&ORD="+a+"&FIRST=1")
   return 
  }

  ShowTable(Nom)
}

function MsgClose()
{
  FocSelTO('rkvid')
}

function Sbm()
{
 <m:if expr='$$^W6'>
 var mazmin=GetVl("rkvid")
 if ( mazmin.length < 2 )
 {
   MsgI("FILLNAME")
   return
 }
 var prm="w4hzgmlz.Sbm.W6;"+ClrRkv(mazmin)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$W6NEWORD^W4HZGMLZ(PRM)' varName='PRM' varValue='prm'/>

 ToKioskMenu(self) 
 return
 </m:if>

 var worker=GetVl("rkvid")

 if ( worker.length > 8 )
 {
   var prm="w4hzgmlz.Sbm0;"+worker
   worker=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$DECROV^W4HZGMLZ(PRM)' varName='PRM' varValue='prm' />
   worker=Trim(worker)
 }

 var prm="w4hzgmlz.Sbm;"+worker
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SHOW^W4HZGMLZ(PRM)' varName='PRM' varValue='prm' />
 //alert("a="+a)
 a=Trim(a)
 if ( a == '2' )
 {
   ChoiceMgr()
   return
 }

 if ( a !== '1' )
 {
    MsgI(a)
    GetId("rkvid").value=""
    return
 }

 ChoiceWaiter(worker)
}

function ToTipMz()
{
 PutHrf("HRFM",HrefWithoutFirst(self))
 var to="w4tipmz3.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GET^%W1PRM("MSD")' />&FIRST=1&CSR=1"

 self.location.replace(to)
}


function Back()
{
  Exit()
}

function Cnc()
{
  if ( W6() )
  {
    var to="w4hzgmlz.jsp?JB="+GetJB()+"&FIRST=1"
    self.location.replace(to)
    return
  }

  Exit()
}

function CallCenter()
{
 <m:if expr='+$$CALLCENTER^W4PRM'>
  return true
 </m:if>
  return false
}

function ToDlv()
{
  MsgI("MV2DLV")
  setTimeout('ToDlv1()',1000)
} 

function ToDlv1()
{
  var prm="w4hzgmlz.ToDlv"
  var a=<m:serverExec expr='W $$^W4TO("DLV")' varName='PRM' varValue='prm' />
  var to=self.location.href
  to=HrefWithoutPrmS(to,"&DLVCSR")
  to=to+"&DLVCSR=1"
  self.location.replace(to)
}

function ToRest()
{
  MsgI("MV2REST")
  setTimeout('ToRest1()',1000)
}  

function ToRest1()
{
  var prm="w4hzgmlz.ToDlv"
  var a=<m:serverExec expr='W $$^W4TO("REST")' varName='PRM' varValue='prm' />
  var to=self.location.href
  to=HrefWithoutPrmS(to,"&DLVCSR")
  to=to+"&DLVCSR=0"
  self.location.replace(to)
}

function ItemCard()
{
  setCookie("PSW"+GetJB(),"MLYIT")
  ShowPsw('2')
}

function ToMly()
{
  setCookie("PSW"+GetJB(),"MLY")
  ShowPsw('2')
}

function MzvMly()
{
 var hrf=HrefWithoutFirst(self)
 PutHrf("HRFB-S",hrf)
 var to="w4mzvmly.jsp?JB="+GetJB()
 self.location.replace(to)
}

function FindOrder()
{
 PutHrf("HREFLS-S",HrefWithoutFirst(self))
 <m:if expr='$$^W4DLVCSR'>
  self.location.replace("w4fnddlv.jsp?JB="+GetJB()+"&FIRST=1")
  return
 </m:if>

 self.location.replace("w4fnd.jsp?JB="+GetJB()+"&VP=FNDORD&VZ=ORDNMB&FIRST=1")
}


function ChoiceGroup(Gr,Line)
{
  //alert("Gr="+Gr+"  Line="+Line)
  var t=GetTblGr()
  for (var i=0 ; i< t.rows.length; i++ )
   {
    if (i==+Line)
     {
       GetTblGr().rows[i].cells[0].style.color="<m:out expr='$$GRCURFG^W4CSS' />"
       GetTblGr().rows[i].cells[0].style.backgroundColor="<m:out expr='$$GRCURBG^W4CSS' />"
     }
    else
     {
       GetTblGr().rows[i].cells[0].style.color="<m:out expr='$$GRFG^W4CSS' />"
       GetTblGr().rows[i].cells[0].style.backgroundColor="<m:out expr='$$GRBG^W4CSS' />"
     }
   }
  var prm="w4hzgmlz.ChoiceGroup;"+Gr+""
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D SETCURGR^W4HZGMLZ(PRM) W 1' varName='PRM' varValue='prm'  />
  ShowPage()
}

function PageDown()
{
 var prm="w4hzgmlz.PageDown"
 var a=<m:serverExec expr='W $$PGDN^W4HZGMLZ' varName='PRM' varValue='prm'/>
 //alert("a="+a)
 if (a =="END") 
  {MsgI("LASTPAGE");return }

 ShowPage()
}

function PageUp()
{
 var prm="w4hzgmlz.PageUp"
 var a=<m:serverExec expr='W $$PGUP^W4HZGMLZ' varName='PRM' varValue='prm'/>

 if (a =="START") 
  {MsgI("FIRSTPAGE");return }

 ShowPage()
}

function ShowPage()
{
 var to=GoHome4()
 self.location.replace(to)
}

function Misc()
{
 PutHrf("HRFBACK-S",HrefWithoutFirst(self,"&NEW=1"))
 self.location.replace("w4opt.jsp?JB="+GetJB()+"&SOPT=POPSH&FIRST=1")
}

<%@ include file="w4cred.jsp" %>

function ToMgrBio()
{
  var hrf=self.location.href
  hrf=HrefWithoutPrmS(hrf,"&MGRBIO")
  hrf=hrf+"&MGRBIO=1"
  self.location.replace(hrf)
}

function Exit()
{
 <m:if expr='$$^W4MVFROM' >
  var prm="w4hzgmlz.Exit" ;
  var a=<m:serverExec expr='D KILL^W4MVFROM W 1' varName='PRM' varValue='prm' />
  var ord=<m:out expr='+$$ORD^W4MVFROM' /> ;
  if ( ord == 0 ) return ;
  self.location.replace("w4ordvw.jsp?JB="+GetJB()+"&ORD="+ord+"&FIRST=1")
  return
 </m:if>

 <m:if expr='$$^W4CHNWTR' >
  var prm="w4hzgmlz.Exit" ;
  var ord=<m:out expr='+$$^W4CHNWTR' /> ;
  var a=<m:serverExec expr='D KILL^W4CHNWTR W 1' varName='PRM' varValue='prm' />
  if ( +ord > 0 )
  { 
   self.location.replace("w4ordvw.jsp?JB="+GetJB()+"&ORD="+ord+"&FIRST=1")
   return
  }
 </m:if>

 <m:if expr='$$TELEPHONE^W4PRM'>
  if (BackHref("HREFMAIN") ) return
  self.location.replace("w4main.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GETP^%W1PRM("MSD")' />&NEW=1")
 </m:if>

 <m:if expr='+$$^W4SMALL!$$DLVWEB^W4DLVCSR' >
  self.close()
  return
 </m:if>

 if (BackHref("HREFMAIN") ) return

 self.location.replace("w4main.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GETP^%W1PRM("MSD")' />&NEW=1")
}

function WorkProgramm()
{
 PutHrf("HRB",HrefWithoutFirst(self))
 var to="w4thn.jsp?JB="+GetJB()+"&FIRST=1" 
 self.location.replace(to)
}

function WorkProgramm2Dispath(dep)
{
 if ( typeof dep == "undefined" ) dep='0'
 PutHrf("HRB",HrefWithoutFirst(self))
 var to="w4thnrep.jsp?JB="+GetJB()+"&DISPATH=1&DAT=<m:out expr='$ZD($$^W4DZ,"DD.MM.YY")' />&MESHAA=00:00&ADSHAA=00:00&DEP="+dep+"&SHOW=1&FIRST=1" 
 self.location.replace(to)
}

function DmnReport()
{
 <m:if expr='$$DELIS^W4PRM'>
  setCookie("PSW"+GetJB(),"DMN",1)
  ShowPsw('2')
  return
 </m:if>

 DmnReport1()
}

function DmnReport1()
{
 PutHrf("HRB",HrefWithoutFirst(self))
 var to="w4dmn.jsp?JB="+GetJB()+"&FIRST=1"
 self.location.replace(to)
}

function DepositReport()
{
 PutHrf("HRB",HrefWithoutFirst(self))
 var to="w4dmn.jsp?JB="+GetJB()+"&DPS=1&FIRST=1" 
 self.location.replace(to)
}

function Diary()
{
  var hrfm=self.location.href 
  PutHrf("HRFM",hrfm)
  self.location.replace("w4ordtrt.jsp?JB="+GetJB()+"&FIRST=1")
}

function Shaon()
{
 PutHrf("HRFCLK",HrefWithoutFirst(self))
 var to="w4clk.jsp?JB="+GetJB()+"&VP=CLK&VZ=WORKERNUMBER&FIRST=1"
 self.location.replace(to)
}

function PresentWatch()
{
 PutHrf("HRFCLK",HrefWithoutFirst(self))
 var to="w4clk.jsp?JB="+GetJB()+"&VP=CLK&VZ=WORKERNUMBER&FIRST=1"
 self.location.replace(to)
}

function ToKiosk(Eng)
{
  var prm="w4hzgmlz.ToKiosk;"+Eng
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("LNG",$S(PRM:"E",1:"H")) W 1' varName='PRM' varValue='prm' /> 
  var hrf=self.location.href
  var to=HrefWithoutPrmS(hrf,"&KIOSKNAME")
  to=to+"&KIOSKNAME=1"
  self.location.replace(to)
}

function DayClosing()
{
  var to="w4clsd.jsp?JB="+GetJB()+"&FIRST=1"
  var hrf=self.location.href
  PutHrf("HRFM-S",hrf) 
  self.location.replace(to)
}

function ZReport()
{
 var to="w4csrrep.jsp?JB="+GetJB()+"&PRM=ZRS&NAME=ZRKSHORT&FIRST=1"
 var hrf=self.location.href
 PutHrf("HRFB-S",hrf)
 self.location.replace(to) 
}

function OnLoad()
{
 IfrUrClear()
 PutHrf("HREF","")

 SaveScrSize()

 if ( W6() ) return

 <m:if expr='$$AUTOUT^W4PRM&$G(@$$^W4PRM@("SLHOV"))'>
  var prm="w4hzgmlz.OnLoad;" 
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) N A S A=$$NOSGSL^W4HZGMLZ S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
  if ( a == "<PUSTO>" ) a="" 
  if ( a !== "" ) MsgA(a)
 </m:if>

 //alert("JB="+GetJB() )
 <m:if expr='+$$MOVEFROM^W4HZGMLZ=0&(+$$CHANGEWAITER^W4HZGMLZ=0)'>
  var hrf=self.location.href
  PutHrf("HREFMLZ",hrf)
 </m:if>

 setCookie("SMALL"+GetJB(),"0",1)
 <m:if expr='$G(%ARG("SMALL"))!$$^W4SMALL'>
  setCookie("SMALL"+GetJB(),"1",1)
 </m:if> 

 setCookie("SUPER"+GetJB(),"0",1)
 <m:if expr='$$SUPER^W3PRM'>
  setCookie("SUPER"+GetJB(),"1",1)
 </m:if> 


 UpdateTime()
 setTimeout("UpdateScreen()",60000)
}


</script>

</head>
<body class="noselect" align="center" onLoad="OnLoad()" style="overflow:hidden" >

<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
<iframe name="cwindow" id="ifr" class="ifr"></iframe>

 <m:exec expr='D ^W4HZGMLZ' />

</m:session>

</body> 
</html>






















































































