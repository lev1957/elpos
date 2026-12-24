function LkmMsg(msg,focto)
{
 if ( typeof focto == 'undefined' ) focto = ""
 var m1=ParseTxt(msg,"\\",1,1)
 var m2=ParseTxt(msg,"\\",2,2)
 var m3=ParseTxt(msg,"\\",3,3)
 var msg

 //alert("m1="+m1)
 if ( m1 == "ERR" && m3.length>0 ) 
 {
   msg="<!>"+unescape(m3)+" ["+m2+"]"
   //alert("msg1="+msg)
   if ( focto == '' ) MsgI(msg)
   else MsgFoc(focto,msg) 
   return
 }

 if ( m1 == "ERR" && m3.length == 0 ) 
 {
   msg=m2
   //alert("msg1="+msg)
   if ( focto == '' ) MsgI(msg)
   else MsgFoc(focto,msg) 
   return
 }

 if ( m1 == "ERRMSG" ) 
 {
   msg="<!>"+unescape(m2)
   //alert("msg2="+msg)
   if ( focto == '' ) MsgI(msg)
   else MsgFoc(focto,msg) 

   return
 }

 if ( m1 == "ERRCD" ) 
 {
   if ( focto == "" ) MsgI(Txt4Msg(m2) )
   else MsgFoc(focto,m2)
   return
 }
}

function LKMQuickId()
{
 var prm="wlmcard.Quickid"
 var a=<m:serverExec expr='W $$QUICKID^WLMCARD' varName='PRM' varValue='prm' />
 a=Trim(a)
 if ( a !== '1' )
 {
  LKMMsg(a)
  return
 }

 LKMFunc()
}

function LKMQckId()
{
 var prm="wlmcard.QckId"
 //alert("LKMQckId")
 var a=<m:serverExec expr='W $$QCKID^WLMCARD($$^WLMPARAM("LKMCARD"))' varName='PRM' varValue='prm' />
 //alert("a="+a)
 a=Trim(a)
 if ( a !== '1' )
 {
  LKMMsg(a)
  return
 }

 LKMFunc("STAT")
}

function LKMSearch()
{
 var hrf=HrefWithoutFirst(self)
 PutHrf("HRFPRMDEF",hrf)
 var to="w4prmdef.jsp?JB="+GetJB()
 to=to+"&SCRN=WLMSRC&OUTPROC=LKMShowList()&VIRTKB=1&FIRST=1"
 //alert("to="+to)

 
 var hrfp=HrefWithoutFirst(parent)
 <m:if expr='$$^WLMPARAM("ORD")'>
 PutHrf("HRFLM-S",hrfp)
 </m:if>

 var prm="wlmproc.LKMSearch" 
 var a=<m:serverExec expr='D:$$^WLMPARAM("ORD") SET^WLMPARAM("PROC","SetLk2Ord()") W 1' varName='PRM' varValue='prm' />
 //self.location.replace(to)
 LKMShowIfr(to)
}

function LKMShowList()
{
 //alert("wlmcard.ShowList")
 var to="wlmshowls.jsp?JB="+GetJB()+"&FIRST=1"
 self.location.replace(to) 
}


function LKMShowIfr(to)
{
 CallIfr(to,"ifr",self,10,"90%","90%","5%","5%")
}

function LKMClose()
{
  parent.ifrHide('MUST','ifr',parent)
}

function Deact()
{
  var prm="wlmproc.Deact"
  var a=<m:serverExec expr='W $$DEACT^WLMCARD' varName='PRM' varValue='prm' />
  a=Trim(a)
  if ( a !== "DEACT" )
  {
    LKMMsg(a)
    return
  }

  MsgI("CARDCANCELLED")
  Sleep(3)
  ppr=parent.parent 
  parent.ifrHide("MUST","ifr")
  if ( ppr !== null && ppr !== undefined )
  {
    ppr.ifrHide("MUST","ifr")
  }
}

function LKMCreate(lk,cr)
{
 //alert("LKMCreate.lk="+lk)
 if ( typeof lk == "undefined" ) lk=""
 if ( typeof cr == "undefined" ) cr=1

 if ( lk == "" )
 {
  var prm="LKMCreate"
  lk=<m:serverExec expr='N A S A=$$^WLMPARAM("LKMCARD") S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
  lk=Trim(lk)
 }

 //alert("lk="+lk)

 if ( lk == "<PUSTO>" ) lk=""

 if ( lk == "" )
 {
   MsgA("CUSTNUMBERMUSTBEFILLED")
   return
 }

 <m:if expr='$$LKMLOCAL^W4PRM'>
 var prm="WLMPROC.LKMCreate-Chk;"+lk
 var a=<m:serverExec expr='N LK S LK=$$^W4PRMSRV(PRM) W $$D^W4L(LK,$$GL^WLKM)' varName='PRM' varValue='prm'/>

 if ( +a > 0 && cr ) 
 {
  MsgA("CUSTEXIST")
  return
 }
 </m:if>

 var prm="wlmproc.LKMCreate;"+lk+";"+cr
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) N LK,CR S LK=$P(PRM,";"),CR=$P(PRM,";",2) D SET^WLMPARAM("LKMCARD",PRM),SET^WLMPARAM($S(CR:"CUSTNEW",1:"CUSTUPD")) W 1' varName='PRM' varValue='prm' />

 LKMFunc() // --> LKMCustomUpdate()
}

function LKMHist()
{
 var divhist=GetId("divhist")
 var divbtn=GetId("divbtn")

 if (divbtn) divbtn.style.display="none"
 if (divhist) divhist.style.display="block"
}

function LKMFunc(FUNC)
{
 if ( typeof FUNC == 'undefined' ) FUNC=""

 //alert("LKMFunc.FUNC="+FUNC)
 //var proc="parent.ifrHide('MUST','ifr')"
 var proc="LKMFullBack()"

 var to="wlmshow.jsp?JB="+GetJB()+"&FIRST=1&PROC="+proc

 if ( FUNC == "" )   
 {
  var prm="wlmproc.LKMFunc"
  var a=<m:serverExec expr='N A S A=$$^WLMPARAM S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
  FUNC=Trim(a)
  if ( FUNC == "<PUSTO>" ) FUNC=""
 }
 //alert("FUNCAFTER="+FUNC)

 if ( FUNC == "ACT" )
 {
  to=to+"&NOBACK=1&HD=INITCARD"
  LKMShowTo(to,FUNC)
 }

 if ( FUNC == "DEACT" )
 {
  to=to+"&HD=CANCELLINGCARD"
  LKMShowTo(to,FUNC)
  return
 }

 if ( FUNC == "CUSTUPD" ||  FUNC == "CUSTNEW" )
 {
  LKMCustomUpdate(FUNC)
  return
 }

 if ( FUNC == "STAT" || FUNC == "ORD" )
 {
  to=to+"&HD=CUSTOMSTATUS"
  //alert("LKMFunc.to="+to+" FUNC="+FUNC)
  LKMShowTo(to,FUNC)
  return
 }

 if ( FUNC == "CUSTDET" )
 {
  var to="wlmhow.jsp?JB="+GetJB()+"&HD=CUSTOMERDETAILS&FIRST=1&NOBACK=1"
  //alert("wlmcard.Sbm.to="+to)
  LKMShowTo(to,FUNC)
  return
 }

}

function LKMShowTo(to,FUNC)
{ 
  if ( typeof FUNC == 'undefined' ) FUNC=""
  if ( FUNC == 'IFR' ) 
  {
    LKMShowIfr(to)
    return
  }

  hrf=HrefWithoutFirst(self)
  PutHrf("HRFLM-S",hrf)

  self.location.replace(to)
}

function LKMFullBack()
{
  var ppifr=GetId("ifr",parent.parent)
  if ( ppifr !== null && ppifr !== undefined )
  {
   parent.parent.ifrHide('MUST','ifr')
   return
  }

  var ppifr=GetId("ifr",parent)
  if ( ppifr !== null && ppifr !== undefined )
  {
   parent.ifrHide('MUST','ifr')
   return
  }
}

function LKMAskSum()
{
 var to="wlmsum.jsp?JB="+GetJB()
 CallIfr(to,"ifr",self,10,"320px","450px","450px","150px")

}

function LKMShowCb()
{
  var to="wlmshowcb.jsp?JB="+GetJB()+"&FIRST=1"
  LKMShowTo(to,'IFR')
}

function LKMPay()
{
 var to="wlmpayvw.jsp?JB="+GetJB()
 self.location.replace(to)
}

function LKMCustomUpdate(func)
{
 if ( typeof func == "undefined" ) func == "0"

 var hrf=parent.parent.location.href

 <m:if expr='$$^WLMPARAM("ORD")'>
 PutHrf("HRFLM-S",hrf)
 </m:if>

 var prm="LKMCustomUpdate"
 var card=<m:serverExec expr='W +$$^WLMPARAM("LKMCARD")' varName='PRM' varValue='prm' />
 if ( card == "0" ) 
 {
   MsgA("CARDNUMBERNOTDEFINED")
   return
 }

 var to="wlmshow.jsp?JB="+GetJB()
 PutHrf("HRFPRMDEF",to) // -- VOZVRAT POSLE w4prmdef

 var to="w4prmdef.jsp?JB="+GetJB()+"&SCRN=WLMLKH&VIRTKB=1&FIRST=1"
 to=to+"&KOT=<m:out expr='$$^WLMPARAM("LKMCARD")_" "_$$TV^%W1DICT($$^%W1LNG,"CUSTCODE")' />"
 //alert("wlmproc.LKMCustomUpdate.to="+to)

 var prm="wlmproc.LKMCustomUpdate"// -- IM LAHZU "ASHER"
 var a=<m:serverExec expr='D:$$^WLMPARAM("ORD") SET^WLMPARAM("PROC","SetLk2Ord()") W 1' varName='PRM' varValue='prm' />

 self.location.replace(to)
}




