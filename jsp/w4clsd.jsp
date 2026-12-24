<html>
<head>
<!-- ----------------------- w4clsd.jsp ----------------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<m:if expr='+$G(JB)=0' >
 <m:setSessionId expr='$$^%W1SsID("W4CLSD")' />
</m:if>

<m:exec expr="D ^%W1ARG,^W4CSS" /> 

<m:if expr='$G(%ARG("FIRST"))' > 
 <m:exec expr='D TMPS^W4MENU K @TMPS D INITUR^W4MENU(1) S @TMPS@(1,"RSIZE")=7 D KILL^%W1PRM("REPORT"),KILL^W4TMPANS(""),KILL^%W1PRM("SETTM")' /> 
</m:if>

<script>
<%@ include file="w1proc.jsp" %>

function MsgClose()
 {
   document.getElementById("ifrmsg").style.visibility = "hidden"
   return // 13/04/20
   Back()
   KillSgCookie()
   document.getElementById("ifrmsg").src=""
 }

function ShowPage(open)
{
  var hrf=HrefWithoutPrm(self,"&OPEN")+"&OPEN="+open
  //alert("w4clsday.ShowPage : hrf="+hrf)
  self.location.replace(hrf)
}

function PageDown()
{
  window.frames[1].scrollBy(1,520)
} 

function PageDownX()
{
  window.frames[2].scrollBy(1,520)
} 
function PageUp()
{
  window.frames[1].scrollBy(1,-520)
} 
function PageUpX()
{
  window.frames[2].scrollBy(1,-520)
} 

function BackCls()
{
   self.location.replace("w4clsd.jsp?JB="+GetJB()+"&PAYOPT=<m:out expr='$G(%ARG("PAYOPT"))' />")
}

function BackW()
{
   PutHrf("HRF","")
   PutHrf("HREF","")

   BackCls()
}

function Back()
 {
   var prm="w4clsd.Back"
   var a=<m:serverExec expr='D KILL^%W1PRM("CLSDAY"),KILL^%W1PRM("CLSDLV") W 1' varName='PRM' varValue='prm' />

   <%@ include file="w4prsmnback.jsp" %>

  var cls=getCookie("CLSDY"+GetJB()) 
  if ( cls !== null && cls !== undefined && cls !=="" )
  {
    setCookie("CLSD"+GetJB(),"",0)
    cls=unescape(cls)
    //alert("cls="+cls)
    self.location.replace(cls)
    return
  }

  if (BackHref("HRFM")) return

  BackCls()
 }

function CloseMenu()
{
 ifrHide('MUST','ifrmenu')
}

function ReportX()
{
 var fr=document.getElementById("ifrmenu")
 PrmIfr(fr,<m:out expr='$$^W4KF(50)' />,<m:out expr='$$^W4KF(680)' />)
 fr.src="w4xmenu.jsp?JB="+GetJB()+"&VZ=ASK&FIRST=1"
}

function ReportY()
{
 var fr=document.getElementById("ifrmenu")
 PrmIfr(fr,<m:out expr='$$^W4KF(200)' />,<m:out expr='$$^W4KF(330)' />)
 fr.src="w4yesno.jsp?JB="+GetJB()+"&YES=parent.SgY()&NO=parent.ifrHide(\'MUST\',\'ifrmenu\')"
}

function SgY()
{
 //alert("w4clsd.SgY")
 ifrHide('MUST','ifrmenu')
 var prm="w4clsd.SgY"
 var a=<m:serverExec expr='N A S A=$$^W4SGYOM("Y") S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
 if ( a== '<PUSTO>' ) a=' ' 
 if ( +ParseTxt(a,";",1,1) < 0 )
  {
    ShowMsg(a)
    return
  }
 //alert("a="+a)

 SetSgCookie('Y')
 MsgI("DONE")
}

function ReportZ()
{
 var prm="w4clsd.ReportZ"
 var a=<m:serverExec expr='W $$TOT^W4CLSDAY("SITRA")' varName='PRM' varValue='prm' />
 //alert("ReportZ: a="+a)
 <m:if expr='+$$Z24^W4PRM=0&(+$$ZOPNDEL^W4PRM=0)' >
 if ( +a > .9 || +a < -.9 )
  {
   MsgI("BALANCENOTZERO") ;
   return ;
  }
 </m:if>

 var fr=document.getElementById("ifrmenu")
 PrmIfr(fr,<m:out expr='$$^W4KF(200)' />,<m:out expr='$$^W4KF(330)' />)
 fr.src="w4yesno.jsp?JB="+GetJB()+"&YES=parent.CloseZ()&NO=parent.ifrHide(\'MUST\','\ifrmenu\')"
}

function SgOvd()
{
 CallIfr("w4sgovd.jsp?JB="+GetJB()+"&WIN=IFR&FIRST=1","ifrmenu",self,100,"90%","90%")
}

function CloseZ()
{
 <m:if expr='$G(@$$^W4PRM@("SGKVZ"))' >
  SgOvd()
  return
 </m:if>

 SgZ()
}

function DefMzSm()
{
  var sid='<m:out expr='$G(@$$^W4PRM@("MZSM","SID"))' />'
  var to='<m:out expr='$G(@$$^W4PRM@("MZSM","URLREG"))' />'
  if ( to=="" ) to="https://posapi.damkasys.co.il/api/v1/coc/add-webhook"

  to=to+"?showPanel=hide"
  to=to+"&secretKey="+sid
  FetchIfr(to)
}

function SgZ()
{
 //alert("w4clsd.SgZ")
 ifrHide('MUST','ifrmenu')

 MsgI("WAIT")
 setTimeout('SgZZ()',300)
} 

function SgZZ()
{
 <m:if expr='$$ZBIG^W4PRM' >
  PutHrf("HRFZ",HrefWithoutFirst(self))
  self.location.replace("w4zbig.jsp?JB="+GetJB()+"&DOCH=Z")
  return
 </m:if>

 <m:if expr='+$$ZBIG^W4PRM=0'>
 var prm="w4clsd.SgZ"
 var a=<m:serverExec expr='N A S A=$$^W4SGYOM("Z") S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
 if ( a== '<PUSTO>' ) a=" "

 //alert("SgZZ.a=="+a)
 if ( +a == -4  )
 {
   MsgI("PREVIOUSZINPROGRESS")
   return
 }

 if ( +ParseTxt(a,";",1,1) < 0 )
  {
    ShowMsg(a)
    return
  }
 </m:if>


 SetSgCookie('Z')

 <m:if expr='$G(@$$^W4PRM@("CIBUS"))'>
  var prm="w4clsd.SgZ-CIBUS"
  var a=<m:serverExec expr='D ^WCIN D SETUP^WCSETUP W 1' varName='PRM' varValue='prm' />
 </m:if>

 <m:if expr='$$MZSM^W4PRM'>
  DefMzSm()
 </m:if>

 //alert("Z2SHVA")
 <m:if expr='$G(@$$^W4PRM@("Z2SHVA"))'>
  MsgI("SENDING2SHVADOING")
 
  //var to=GoHome4() // -- 30.11.22
  var to=self.location.href
  PutHrf("HRFS",to)

  setTimeout('Send2Shva()',400)
  return
 </m:if>

 MsgI("DONE")
 Back()
}

function Send2Shva()
{
 self.location.replace("w4crtrn.jsp?JB="+GetJB()+"&FIRST=1")
}

function SetSgCookie(vl)
{
 setCookie ("SG"+GetJB(),vl,2)
}

function KillSgCookie()
{
 setCookie ("SG"+GetJB(),"",0)
}

function ShowMsg(a)
{
  var tbl=""
  if ( a.indexOf(";") > -1 )
   {
     tbl=ParseTxt(a,";",2,2)
     a=ParseTxt(a,";",1,1)
   }
  //alert("a="+a+" tbl="+tbl)

  if ( +a == -2 ) { MsgI("MAKINGCLOSINGDAYFROMOTHERTERMINAL",tbl);return }
  if ( +a == -3 ) { MsgI("LISTOFOPENORDERS",tbl);return }

  MsgI("Error "+a)
  KillSgCookie()
}

function ChangeCursor(El)
{
  El.style.cursor="pointer"
} 

function Misc()
{
 PutHrf("HRFBACK-S",HrefWithoutFirst(self))
 var to="w4opt.jsp?JB="+GetJB()+"&SOPT=POPSH&FIRST=1"
 self.location.replace(to)
}

function CloseCash()
{
 var yes=confirm(Txt4Msg("AREYOUSURE?"))
 if ( !yes ) return
 var prm='w4clsday.CloseCash'
 var a=<m:serverExec expr='S A=$$CLOSECASH^W4CLSDAY S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
 if ( a == "<PUSTO>" ) a = "" 
 ;
 if ( a !== '1' )
 {
   MsgI(a)
   return
 }

 MsgI("DONE")
 self.location.reload()
}

var t=null

function OnLoad()
{
 <m:if expr='$G(%ARG("PAYOPT"))'>
  var wd=screen.availWidth
  var prm="w4main.OnLoad;"+wd
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("WDSCR",PRM) W 1' varName='PRM' varValue='prm' />

  t=setTimeout('self.location.reload()',15000)
 </m:if>

 if ( t !== null && t !== undefined )
 {
  <m:if expr='+$G(%ARG("PAYOPT"))=0'>
  clearTimeout(t)
  </m:if>
}

 var fr=document.getElementById("ifrtbl")
 fr.style.width="98%"

 <m:if expr='$G(%ARG("DISP"))'>
  fr.style.height="600px"
  fr.style.top="100px"
 </m:if>

 <m:if expr='+$G(%ARG("WAITER"))=0&(+$G(%ARG("DISP"))=0)'>
  var Top="100px"
  var hg="600px"

  <m:if expr='$$1024^W4WDSCR'>
  Top="90px"
  hg="500px"
  </m:if>

  <m:if expr='$G(%ARG("PAYOPT"))' >
   hg="90%"
   Top="60px"
  </m:if>

  fr.style.height=hg
  fr.style.top=Top

  if ( +TabletValue() == 2 )
  {
  fr.style.height="600px"
  fr.style.top="320px"
  } 

  if ( +TabletValue() == 1 )
  {
  fr.style.height="500px"
  } 
 </m:if>

 <m:if expr='$G(%ARG("WAITER"))&(+$G(%ARG("DISP"))=0)'>
  var Top="100px"
  hg="700px"
  <m:if expr='$$1024^W4WDSCR'>
   hg="600px"
  </m:if>

  <m:if expr='$G(%ARG("PAYOPT"))' >
   hg="85%"
   Top="80px"
  </m:if>

  fr.style.height=hg
  fr.style.top=Top
 </m:if>

 fr.style.left="1%"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
 frsrc(fr)
}

function frsrc(fr)
{
 fr.src="w4clsday.jsp?JB="+GetJB()+"&FIRST=1&OPEN=<m:out expr='+$G(%ARG("OPEN"),1)' />&WAITER=<m:out expr='$G(%ARG("WAITER"))' />&DLV=<m:out expr='$G(%ARG("DLV"))' />&PAYOPT=<m:out expr='$G(%ARG("PAYOPT"))' />"
}

function CloseIfr()
{
 GetId("ifrmenu").style.visibility="hidden"
 GetId("ifrmenu").src=""
}

function OnUnload()
{
 if ( t !== null && t !== undefined )
 {
  clearTimeout(t)
 }

 var prm="w4clsd.OnUnload"
 var a=<m:serverExec expr='D RESTDLV^W4CLSDAY W 1' varName='PRM' varValue='prm' />
}

</script>
</head>

<body class="noselect" onLoad='OnLoad()' onUnload="OnUnload()" onMouseDown="CloseIfr()" >

<iframe name="msg" id="ifrmsg" class="ifr"></iframe>
<iframe name="tbl" id="ifrtbl" class="ifr" ></iframe>
<iframe name="xmenu" id="ifrmenu" class="ifr"></iframe>

<m:exec expr="D KB^W4CLSDAY" />

</m:session>
</body>
</html>



























