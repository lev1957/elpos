function WbMsg(msg,focto)
{
 if ( typeof focto == 'undefined' ) focto = ""
 var m1=ParseTxt(msg,"\\",1,1)
 var m2=ParseTxt(msg,"\\",2,2)
 var m3=ParseTxt(msg,"\\",3,3)
 var msg

 //alert("m1="+m1)
 if ( m1 == "ERR" ) 
 {
   msg="<!>"+unescape(m3)+" ["+m2+"]"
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

function WbQuickId()
{
 var prm="wbcard.Quickid"
 var a=<m:serverExec expr='W $$QUICKID^WBCARD' varName='PRM' varValue='prm' />
 a=Trim(a)
 if ( a !== '1' )
 {
  WbMsg(a)
  return
 }

 WbShowRes()
}

function WbQckId()
{
 var prm="wbcard.QckId"
 //alert("WbQckId")
 var a=<m:serverExec expr='W $$QCKID^WBCARD($$^WBPARAM("BSCARD"))' varName='PRM' varValue='prm' />
 //alert("a="+a)
 a=Trim(a)
 if ( a !== '1' )
 {
  WbMsg(a)
  return
 }

 WbShowRes()
}

function WbAdvancedSearch()
{
 var hrf=HrefWithoutFirst(self)
 PutHrf("HRFPRMDEF",hrf)
 var to="w4prmdef.jsp?JB="+GetJB()
 to=to+"&SCRN=WBADVSRC&OUTPROC=WbShowList()&VIRTKB=1&FIRST=1"
 //alert("to="+to)

 //self.location.replace(to)
 WbShowIfr(to)
}

function WbShowList()
{
 //alert("wbcard.ShowList")
 var to="wbshowls.jsp?JB="+GetJB()+"&FIRST=1"
 /*
 <m:if expr='$$^WBPARAM("ACT")' >
  //alert("wbcard.ShowList.to="+to)
  WbShowIfr(to)
  return
 </m:if>
 */
 self.location.replace(to) 
}


function WbShowIfr(to)
{
 CallIfr(to,"ifr",self,10,"90%","90%","5%","5%")
}

function WbSearch()
{
 var to="w4prmdef.jsp?JB="+GetJB()
 to=to+"&SCRN=WBQIDNT&OUTPROC=WbQuickId()&VIRTKB=1&FIRST=1"
 //alert("to="+to)

 WbShowIfr(to)
}

function WbClose()
{
  <m:if expr='$$^WBPARAM("ORD")="PAY"'>
   BackHref("HRFBLPAY",parent)
   return
  </m:if>

  parent.ifrHide('MUST','ifr',parent)
}

function WbClub(proc)
{
 if ( typeof proc == 'undefined' ) proc=""
 //alert("WbClub.proc="+proc)

 var gl="B1CLUB"
 var padding="10"
 var to="w4find.jsp?JB="+GetJB()
 to=to+"&GL="+gl+"&PADDING="+padding+"&HD=CHOICECLUB&FSZ=14&NRZ=3&DLM=\\&PROC="+proc+"&SHOWPAGE=1"
 //alert("WbClub.to="+to)
 CallIfr(to,"ifr")
}

function Deact()
{
  var prm="wbproc.Deact"
  var a=<m:serverExec expr='W $$DEACT^WBCARD' varName='PRM' varValue='prm' />
  a=Trim(a)
  if ( a !== "DEACT" )
  {
    WbMsg(a)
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

function WbCustomUpdate()
{
 var to="w4prmdef.jsp?JB="+GetJB()
 to=to+"&SCRN=WBLKH&VIRTKB=1&FIRST=1&OUTPROC=WbShowCust()"
 //alert("to="+to)

 WbShowIfr(to)
}

function WbShowCust()
{
 var hd="CUSTOMUPDATE"
 var to="wbshow.jsp?JB="+GetJB()+"&HD="+hd+"&PROC=WbCustUpd()"
 //alert("WbShowCust.to="+to)
 
 WbShowIfr(to)
}

function WbCustUpd()
{
 var prm="wbproc.WbCustUpd"
 var a=<m:serverExec expr='W $$CUSTUPD^WBLKH' varName='PRM' varValue='prm' />
 a=Trim(a)
 //alert("a="+a)
 if ( a !== '1' )
 {
   WbMsg(a)
   return
 }

 MsgI("DONE")
 Sleep(1)
 WbFullBack()
}

function WbShowRes(FUNC)
{
 if ( typeof FUNC == 'undefined' ) FUNC=""

 //var proc="parent.ifrHide('MUST','ifr')"
 var proc="WbFullBack()"

 <m:if expr='$$^WBPARAM("ORD")' >
  proc="BackHref('HRFHZ',parent)"
 </m:if>

 <m:if expr='$$^WBPARAM("ORD")="PAY"' >
  var to="w4card.jsp?JB="+GetJB()+"&VP=BSL&VZ=PAY"
  //alert("WbShowRes.to="+to)
  parent.location.replace(to)
  return
 </m:if>

 <m:if expr='$$^WBPARAM("DEACT")' >
  proc="parent.Deact()"
 </m:if>

 <m:if expr='$$^WBPARAM("LOADC")' >
  proc="WbAskSum()"
 </m:if>

 <m:if expr='$$^WBPARAM("DELLOAD")' >
  proc="WbShowCb()"
 </m:if>

 var to="wbshow.jsp?JB="+GetJB()+"&FIRST=1&PROC="+proc

 <m:if expr='$$^WBPARAM("ACT")' >
  to=to+"&NOBACK=1&HD=INITCARD"
  WbShowTo(to,FUNC)
 </m:if> 

 <m:if expr='$$^WBPARAM("DEACT")' >
  to=to+"&HD=CANCELLINGCARD"
  WbShowTo(to,FUNC)
  return
 </m:if>

 <m:if expr='$$^WBPARAM("STAT")!$$^WBPARAM("ORD")!($$^WBPARAM("ORD")="PAY")' >
  to=to+"&HD=CUSTOMSTATUS"
  WbShowTo(to,FUNC)
  return
 </m:if>

 <m:if expr='$$^WBPARAM("ITRA")!$$^WBPARAM("DELLOAD")' >
  to=to+"&HD=CUSTOMBALANCE"
  WbShowTo(to,FUNC)
  return
 </m:if>

 <m:if expr='$$^WBPARAM("CUSTDET")' >
  var to="wbshow.jsp?JB="+GetJB()+"&HD=CUSTOMERDETAILS&FIRST=1&NOBACK=1"
  //alert("wbcard.Sbm.to="+to)
  WbShowTo(to,FUNC)
  return
 </m:if>

 <m:if expr='$$^WBPARAM("CUSTUPD")!$$^WBPARAM("CUSTNEW")' >
  //alert("CustomUpdate")
  WbCustomUpdate(FUNC)
  return
 </m:if>

 <m:if expr='$$^WBPARAM("LOADC")' >
  to=to+"&HD=CUSTOMBALANCE"
  WbShowTo(to,FUNC)
  return
 </m:if>

}

function WbShowTo(to,FUNC)
{ 
  if ( typeof FUNC == 'undefined' ) FUNC=""
  if ( FUNC == 'IFR' ) 
  {
    WbShowIfr(to)
    return
  }

  self.location.replace(to)
}

function WbFullBack()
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

function WbAskSum()
{
 var to="wbsum.jsp?JB="+GetJB()
 CallIfr(to,"ifr",self,10,"320px","450px","450px","150px")

 /*
 var hrf=HrefWitoutFirst(self)
 PutHrf("HRFWBS",hrf)
 self.location.replace(to)
 */
}

function WbShowCb()
{
  var to="wbshowcb.jsp?JB="+GetJB()+"&FIRST=1"
  WbShowTo(to,'IFR')
}

function WbPay()
{
 var to="wbpayvw.jsp?JB="+GetJB()
 self.location.replace(to)
}


