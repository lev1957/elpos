
function WmMsg(msg,focto)
{
 if ( typeof focto == 'undefined' ) focto = ""

 var m1=ParseTxt(msg,"\\",1,1)
 var m2=ParseTxt(msg,"\\",2,2)
 var msg

 //alert("m1="+m1)
 if ( m1 == "ERRCD" ) 
 {
   var m3=""
   m3=ParseTxt(m2,";",2,2)
   m2=ParseTxt(m2,";",1,1)
   //alert("m2="+m2+" m3="+m3) 
   if ( focto == "" ) MsgI(m2,m3)
   else MsgFoc(focto,m2,m3)
   return
 }

 if ( m1 !== "0" ) 
 {
   if ( m2 =="" ) m2="ERROR"
   msg="<!>["+m1+"] "+unescape(m2)
   //alert("msg2="+msg)
   if ( focto == '' ) MsgI(msg)
   else MsgFoc(focto,msg) 

   return
 }

}

function WmQckId()
{
 var prm="wmcard.QckId"
 //alert("WmQckId")
 var a=<m:serverExec expr='W $$SBM^WMCARD($$^WMPARAM("BSCARD"))' varName='PRM' varValue='prm' />
 //alert("a="+a)
 a=Trim(a)
 if ( a !== '0' )
 {
  WmMsg(a)
  return
 }

 WmShowRes()
}

function WmShowIfr(to)
{
 CallIfr(to,"ifr",self,10,"90%","90%","5%","5%")
}

function WmClose()
{
  <m:if expr='$$^WMPARAM("ORD")="PAY"'>
   BackHref("HRFMPPAY",parent)
   return
  </m:if>

  parent.ifrHide('MUST','ifr',parent)
}

function WmShowRes(FUNC)
{
 if ( typeof FUNC == 'undefined' ) FUNC=""
 
 <m:if expr='$$^WMPARAM("INITCARD")' >
  var to="w4prmdef.jsp?JB="+GetJB()
  to=to+"&WIN=IFR&SCRN=WMLKH&VIRTKB=1&FIRST=1&OUTPROC=WmShowCust()"
  WmShowTo(to,FUNC)
  return
 </m:if> 

 //var proc="parent.ifrHide('MUST','ifr')"
 var proc="WmFullBack()"

 <m:if expr='$$^WMPARAM("LOADC")!($$^WMPARAM("ORD")="PAY")' >
  proc="WmAskSum()"
 </m:if>

 <m:if expr='$$^WMPARAM("DELLOAD")' >
  proc="WmShowCb()"
 </m:if>

 <m:if expr='$$^WMPARAM("ORD")' >
  proc="BackHref('HRFHZ',parent)"
 </m:if>

 var to="wmshow.jsp?JB="+GetJB()+"&FIRST=1&PROC="+proc

 <m:if expr='$$^WMPARAM("LOADC")' >
  to=to+"&HD=CUSTOMBALANCE"
 </m:if>

 WmShowTo(to)
}

function WmShowTo(to,FUNC)
{ 
  if ( typeof FUNC == 'undefined' ) FUNC=""
  if ( FUNC == 'IFR' ) 
  {
    WmShowIfr(to)
    return
  }

  self.location.replace(to)
}

function WmShowCust()
{
 var prm="wmproc.WmShowCust"
 var a=<m:serverExec expr='W $$^WMLKH' varName='PRM' varValue='prm' />
 //alert("WmShowCust.a="+a)
 if ( a=='0' )
 { 
   var to="wmshow.jsp?JB="+GetJB()+"&FIRST=1&PROC=WmFullBack()"
   WmShowTo(to)
   return
 }

 WmMsg(a)
}

function WmFullBack()
{
  var ppifr=GetId("ifr",parent.parent)
  //alert("ppifr1="+ppifr)
  if ( ppifr !== null && ppifr !== undefined )
  {
   parent.parent.ifrHide('MUST','ifr')
   return
  }

  var ppifr=GetId("ifr",parent)
  //alert("ppifr2="+ppifr)
  if ( ppifr !== null && ppifr !== undefined )
  {
   parent.ifrHide('MUST','ifr')
   return
  }
}

function WmAskSum()
{
 var to="wmsum.jsp?JB="+GetJB()
 var Left="450px"
 var Top="150px"
 
 <m:if expr='$$^WMPARAM("ORD")="PAY"'>
  Left="300px"
  Top="100px"
 </m:if>

 CallIfr(to,"ifr",self,10,"320px","450px",Left,Top)

}

function WmShowCb()
{
  var to="wmshowcb.jsp?JB="+GetJB()+"&FIRST=1"
  WmShowTo(to,'IFR')
}

function WmPay()
{
 var to="wmpayvw.jsp?JB="+GetJB()
 self.location.replace(to)
}





