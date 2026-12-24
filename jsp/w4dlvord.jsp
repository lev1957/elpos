<html>
<head>
<title>Order List</title>
<!-- ----------------------- w4dlvord.jsp ----------------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS' /> 

<m:exec expr='D ^%W1ARG K:$G(%ARG("NEW")) JB,%ARG("JB")' />

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4ORD")' />
</m:if>

<m:exec expr='D KILL^%W1PRM("MSGFROMSAVED"),KILL^%W1PRM("WINDLV") K @$$^W4TMPORD' /> 

<%@ include file="w4stylebut.jsp" %>
<%@ include file="w3dhtml.jsp" %>

<style>
#TblOrd th:first-child {
 border-top-right-radius: 8px;
}

#TblOrd th:last-child {
 border-top-left-radius: 8px;
}

tr.trtd td {
 font-size :<m:out expr='$$^W3FSZ(16)' />
}

body, div, p {
  user-select: text;
}

<m:if expr='$$^W4TABLET=2'>
input[type="radio"]{
  transform: scale(2.5)
} 

input[type="checkbox"]{
  transform: scale(2.5)
} 
</m:if>

</style>

<script>
<%@ include file="w1proc.jsp" %>
<%@ include file="w3dlvbut.jsp" %>
<%@ include file="w4mail.jsp" %>
<%@ include file="w4search.jsp" %>

var tOut
var Dly

function SetDly()
{
  Dly="<m:out expr='+$G(@$$^W4PRM@("REFRESHD"))' />"
  if ( isNaN(Dly) ) Dly=30000 
  Dly=+Dly 
  if ( Dly<30000 ) Dly=30000
}

function OnKeyPress(e)
{
 if (e===null) return;
 if (e===undefined) return;
 if (e.keyCode !==13 && e.which !== 13 ) return;
 ShowOrds()
}

function ShowCallTo()
{
 var to=self.location.href
 to=HrefWithoutPrmS(to,"&CALLTO")
 to=HrefWithoutPrmS(to,"&MEDAT")
 to=HrefWithoutPrmS(to,"&ADDAT")
 to=HrefWithoutPrmS(to,"&CALLTOORD")
 to=to+"&CALLTO=2&CALLTOORD="+GetVl("ordernmb")+"&MEDAT="+GetVl("MEDAT:D")+"&ADDAT="+GetVl("ADDAT:D")
 self.location.replace(to)
}

function ToOrdDet()
{
 var to="w3orddet.jsp?JB="+GetJB()+"&W4LKH=1&FIRST=1&DLVORD=1"
 return to
}

function PrintAllOrds(mdb)
{
 var res=confirm(Txt4Msg("AREYOUSUREPRINTALLORDSTOMORROW"))
 if ( !res ) return
 if ( typeof mdb == 'undefined' ) mdb = '1'
 var prm="w4dlvord.PrintAllOrds;"+mdb
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PRINTALLORDS^W4DLVORD(PRM) W 1' varName='PRM' varValue='prm' />
 //alert("DONE")
 MsgI("DONE")
}

function PrintAllKotMdb()
{
 var prm="w4dlvord.PrintAllKotMdb"
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PRINTALLKOTMDB^W4DLVORD W 1' varName='PRM' varValue='prm' />
 //alert("DONE")
 MsgI("DONE")
}

function Print(pc,fromdat,todat,code)
{
 GetId("TblBut").style.visibility="hidden"
 ChangeFontSize(-1)
 self.print()
 Sleep(5)
 self.location.reload()
}

function PrintDocs(ord,prmdb)
{
  <m:if expr='$$DELIS^W4PRM'>
   var prm="w4dlvord.PrintDocs;"+ord

   var wasprint=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W +$G(@$$^W4GL("W4PCDOC")@(+PRM))' varName='PRM' varValue='prm' />
   if ( wasprint=='0' )
   {
    var print=confirm(Txt4Msg("AREYOUSUREWANTPRINT2DISPATHER"))
    if ( !print ) return 
   } 
   else
   {
    var print=prompt(Txt4Msg("PRINT2DISPAGAIN?"))
    if ( isNaN(print) ) return
    if ( +print == 0 ) return
    if ( +print == 2 )
    {
      var el=GetId("btnpcdoc"+ord)
      if ( el ) el.style.backgroundColor="white"
      var a=<m:serverExec expr='N HZM S HZM=$$^W4PRMSRV(PRM) K:HZM @$$^W4GL("W4PCDOC")@(HZM) W 1' varName='PRM' varValue='prm' />
      return
     }
   }
   var prm="w4dlvord.PrintDocs;"+ord
   var a=<m:serverExec expr='N HZM,DLVORD S HZM=$$^W4PRMSRV(PRM),DLVORD="" D HZMMSL^W4HZMIT W 1' varName='PRM' varValue='prm' />
   //alert("a="+a)
   if ( a < 1 )
    { MsgI("NOTPRINTED") } 
   if ( a== 1 )
   {
    MsgI("PRINTED")
    var el=GetId("btnpcdoc"+ord)
    if ( el ) el.style.backgroundColor="orange"
   }
   return
 </m:if>

  if ( typeof prmdb == 'undefined' ) prmdb=0
  var to="w4prndocs.jsp?JB="+GetJB()+"&ORD="+ord+"&PRMDB="+prmdb

  CallIfr(to,"ifr",self,10,"30%","80%","35%","10%")
}

function DelOnly()
{
 var hrf=self.location.href
 if (hrf.indexOf("&DELONLY=1") > -1 ) GetId("delonly").checked=false
 else { GetId("delonly").checked=true }

 ShowOrds()
}

function ShowOrds()
{
 var ord=GetVl("ordernmb")
 //alert("ShowOrds.ord="+ord)
 
 if ( !isNaN(ord) && ord !== "" )
 { 
   var prm="w4dlvord.ShowOrds;"+ord
   var vis=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$VIS^W4DLVORD(PRM)' varName='PRM' varValue='prm' />
   vis=Trim(vis)
   if ( vis !== '1' )
   {
    GetId("ordernmb").value=""
    ShowOrd(ord)
    return
   } 
 }
 
 var hrf=self.location.href
 to=ParseTxt(hrf,"?",1,1)
 to=to+"?JB="+GetJB()
 to=to+"&KNDO="+GetVl("kindords")
 to=to+"&MKR="+GetVl("mkr")
 to=to+"&SUGTS="+GetVl("paymkind")
 to=to+"&NOSENDEDORDS="+GetVl("nosendedords")
 to=to+"&SENDEDORDS="+GetVl("sendedords")
 to=to+"&NOPAIDORDS="+GetVl("nopaidords")
 to=to+"&PAIDORDS="+GetVl("paidords")
 to=to+"&DELETEDORDS="+GetVl("deletedords")
 to=to+"&DELONLY="+GetVl("delonly")
 to=to+"&FUTUREORDS="+GetVl("futureords")
 to=to+"&BIDS="+GetVl("bids")
 to=to+"&SHOWTAW="+GetVl("showtaw")
 to=to+"&HZMLAK="+ClrVl("hzmlak")
 to=to+"&CUSTOM="+ClrVl("custom")
 to=to+"&ORDER="+ord
 to=to+"&MEDAT=<m:out expr='$G(%ARG("MEDAT"))' />"
 to=to+"&ADDAT=<m:out expr='$G(%ARG("ADDAT"))' />"
 to=to+"&TODAY=<m:out expr='$G(%ARG("TODAY"))' />"
 to=to+"&TOMORROW=<m:out expr='$G(%ARG("TOMORROW"))' />"
 to=to+"&ADDR="+ClrVl("addr")

 <m:if expr='$G(%ARG("MESUM"))'>
  to=to+"&MESUM=<m:out expr='$G(%ARG("MESUM"))' />"
 </m:if>

 <m:if expr='$G(%ARG("ADSUM"))'>
  to=to+"&ADSUM=<m:out expr='$G(%ARG("ADSUM"))' />"
 </m:if>

 <m:if expr='$G(%ARG("DISPATH"))&$G(%ARG("TAW"))'>
 to=to+"&TAW=1"
 </m:if>

 var nmkindsort=document.getElementsByName("kindsort")

 if ( nmkindsort !== null && nmkindsort !== undefined )
 {
  if ( nmkindsort.length>0 )
  {
   if ( nmkindsort[0].checked ) 
   {
    to=to+"&ALLORDS=1"
   }

   if ( nmkindsort[1].checked ) 
   {
    to=to+"&ALLORDS=0"
   }
  }
 }

 var nmtimesort=document.getElementsByName("timesort")
 if ( nmtimesort !== null && nmtimesort !== undefined )
 {
  if ( nmtimesort.length >0 )
  {
   if ( nmtimesort[0].checked ) 
   {
    to=to+"&TIMESORT=1"
   }

   if ( nmtimesort[1].checked ) 
   {
    to=to+"&TIMESORT=2"
   }

   if ( nmtimesort[2].checked ) 
   {
    to=to+"&TIMESORT=3"
   }
  } 
 } 

 var nmsortasc=document.getElementsByName("sortasc")
 if ( nmsortasc !== null && nmsortasc !== undefined )
 {
  if ( nmsortasc.length > 0 )
  {
   if ( nmsortasc[0].checked ) 
   {
    to=to+"&ASCENDING=1"
   }

   if ( nmsortasc[1].checked ) 
   {
    to=to+"&ASCENDING=0"
   }
  }
 }

 var nmview=document.getElementsByName("short")
 if ( nmview !== null && nmview !== undefined )
 {
  if ( nmview.length > 0 )
  {
   if ( nmview[0].checked ) 
   {
    to=to+"&SHORTSHOW=0"
   }
   
   if ( nmview[1].checked ) 
   {
    to=to+"&SHORTSHOW=1"
   }
  }
 }

 to=to+"&DISPATH=<m:out expr='$G(%ARG("DISPATH"))' />"
 to=to+"&MY=<m:out expr='$G(%ARG("MY"))' />"

 //alert("to="+to)
 self.location.replace(to)
}

function ShowDetNotes(ord)
{
  var to="w4detnotvw.jsp?ORD="+ord
  CallIfr(to,"ifr",self,10,"80%","80%","10%","10%")
}

function OnChangePrm()
{
  var show=GetId("show")
  show.style.backgroundColor="red" 
  show.style.color="yellow" 
}

function ShowOrd(Nom)
{
 SaveScrollY(self,"DLVORD")

 clearTimeout(tOut)
 //Dly=0
 var el=GetId("ord"+Nom)
 if ( el !== null && el !== undefined )
 {
  var elc=el.cells[0]
  if ( elc !== null && elc !== undefined )
  {
   CurrentBorder(elc)
  }
 }
 var prm="w4dlvord.ShowOrd;<m:out expr='$G(%ARG("HIST"))' />;"+Nom 
 
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D KILL^%W1PRM("SAVEORD") D:+$$VIEWRCV^W4DLVORD=0&(+PRM=2) PUT^%W1PRM("WINDLV",1) N HZ,STG S HZ=$P(PRM,";",2),STG=$$STAGE^W4HZMST(HZ) W "1;"_STG' varName='PRM' varValue='prm' />
 a=Trim(a)
 var stage=ParseTxt(a,";",2)

if ( stage == "1" )
 {
  var hrf=HrefWithoutFirst(parent)
  PutHrf("HRF-S",hrf) // HREF
  parent.location.replace("w4menu.jsp?JB="+GetJB()+"&ORD="+Nom+"&STAGE="+stage+"&FIRST=1")
  return
 }

 <m:if expr='$$VIEWRCV^W4DLVORD' >
  var hrf=HrefWithoutFirst(parent)
  PutHrf("HRF-S",hrf) // HREF
  parent.location.replace("w4ordvw.jsp?JB="+GetJB()+"&ORD="+Nom+"&VIEW=1&FIRST=1")
  return
 </m:if>

 <m:if expr='$$VIEWRCV^W4DLVORD' >
  var hrf=HrefWithoutFirst(parent)
  PutHrf("HRF-S",hrf) // HREF
  parent.location.replace("w4ordvw.jsp?JB="+GetJB()+"&ORD="+Nom+"&VIEW=1&FIRST=1")
  return
 </m:if>

 var hrf=HrefWithoutFirst(self)
 PutHrf("HRF-S",hrf)  // HREF

 var to="w4ordvw.jsp?JB="+GetJB()+"&ORD="+Nom+"&FIRST=1"
 to=to+"&HIST=<m:out expr='$G(%ARG("HIST"))' />"
 //alert("to="+to)

 CallIfr(to,"ifr",self,10,"94%","96%","3%","2%")

} 

function TAW()
{
 <m:if expr='+$G(%ARG("TAW"))' >
  return true
 </m:if>
 return false
}

var mord=new Array
function SetCook(ord)
{
 //alert("SetCook")
 //mord[ord]="1" 
 //setCookie("DLVORDCHK"+ord+GetJB(),'1',1)
}

function ClrCook(ord)
{
 //alert("ClrCook")
 //mord[ord]="0"
 //setCookie("DLVORDCHK"+ord+GetJB(),'',0)
}

function OrdClick(ord)
{
 var chk=GetId("chk"+ord)
 var flag=""
 //if ( mord[ord] !== null && mord[ord] !== undefined ) flag=mord[ord]
 if ( flag == "1" ) return

 var prm='w4dlvord.OrdClick;'+ord
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$ITRARL^W4HZMST(PRM)' varName='PRM' varValue='prm' />
 a=Trim(a)
 //alert("a="+a) 
 /*
 if ( +a < -.5 )
 {
   MsgI('PAIDTOOMUCH')
   return
 }
 */

 if ( chk !== null && chk !== undefined )
 {
  chk.click()
 } 
} 

function ChkClick(ord)
{
 //alert("ChkClick") 
 var flag=""
 //if ( mord[ord] !== null && mord[ord] !== undefined ) flag=mord[ord]
 //alert("flag="+flag)
 //if ( flag == "1" ) return
 var chk=GetId("chk"+ord)
 //alert("chk="+chk)
 if ( chk !== null && chk !== undefined )
 {
  CheckBox(ord,chk)
 }
} 

function SetChLb(ord)
{
 //alert('1')
 SetCook(ord)
 GetId("lbsnd"+ord).innerHTML="<img src='w4chkboxc.png' />"
}

function ClrChLb(ord)
{
 ClrCook(ord)
 GetId("lbsnd"+ord).innerHTML="<img src='w4chkboxn.png' />"
}

function CheckBox(ord,el)
{
  //alert("CheckBox.el="+el.checked+" ord="+ord)
  var prm
  if ( el.checked )
  {
    prm=1
    SetChLb(ord)
    clearTimeout(tOut)
  }
  else
  {
    prm=0
    ClrChLb(ord)
  }

  prm='w4dlvord.CheckBox;'+prm+";"+ord+";0"
  //alert("prm="+prm)
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SETDLV^W4DLVORD(PRM)' varName='PRM' varValue='prm' />  
  a=Trim(a)
  if ( a=='ITRA' )
  {
    setCookie("DLVORD"+GetJB(),ord,1)
    el.checked=false
    CallIfr("w4chkpsw.jsp?JB="+GetJB()+"&HEAD=NOFULLPAID","ifr")
  }
}

function ClickReady(ord,el)
{
  var prm
  if ( el.checked )
  {
    prm=1
    GetId("lbready"+ord).innerHTML="<img src='w4chkboxc.png'>"
    GetId("ready"+ord).style.backgroundColor="lightgreen"
  }
  else
  {
    prm=0
    GetId("lbready"+ord).innerHTML="<img src='w4chkboxn.png'>"
    //ClrCook(ord)
  }
  //alert("prm="+prm)
  prm='w4dlvord.ClickReady;'+prm+";"+ord
  //alert("prm="+prm)
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SETREADY^W4DLVORD(PRM)' varName='PRM' varValue='prm' />  
  a=Trim(a)
  //alert("a="+a)
  <m:if expr='$G(@$$^W4PRM@("SENDREADY"))'>
  if ( a == '3' )
  {
   SendMail("Order "+ord,ord,"HZ")
  }
  </m:if>
}

function ClickCall(ord,el)
{
  var prm
  if ( el.checked )
  {
    prm=1
    GetId("lbcall"+ord).innerHTML="<img src='w4chkboxc.png'>"
  }
  else
  {
    prm=0
    GetId("lbcall"+ord).innerHTML="<img src='w4chkboxn.png'>"
    //ClrCook(ord)
  }
  //alert("prm="+prm)
  prm='w4dlvord.ClickCall;'+prm+";"+ord
  //alert("prm="+prm)
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SETCALL^W4DLVORD(PRM)' varName='PRM' varValue='prm' />  
  a=Trim(a)
}
 
function ClickPrep(ord,el)
{
  var prm
  if ( el.checked )
  {
    prm=1
    GetId("lbprep"+ord).innerHTML="<img src='w4chkboxc.png'>"
  }
  else
  {
    prm=0
    GetId("lbprep"+ord).innerHTML="<img src='w4chkboxn.png'>"
    //ClrCook(ord)
  }
  //alert("prm="+prm)
  prm='w4dlvord.ClickPrep;'+prm+";"+ord
  //alert("prm="+prm)
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SETPREP^W4DLVORD(PRM)' varName='PRM' varValue='prm' />  
  a=Trim(a)
}
 
function ClickSuppl(ord,el)
{
  var prm
  if ( el.checked )
  {
    prm=1
    GetId("lbsuppl"+ord).innerHTML="<img src='w4chkboxc.png'>"
  }
  else
  {
    prm=0
    GetId("lbsuppl"+ord).innerHTML="<img src='w4chkboxn.png'>"
    //ClrCook(ord)
  }
  //alert("prm="+prm)
  prm='w4dlvord.ClickSuppl;'+prm+";"+ord
  //alert("prm="+prm)
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SETSUPPL^W4DLVORD(PRM)' varName='PRM' varValue='prm' />  
  a=Trim(a)
}
 
function SendBids()
{
 var prm="w4dlvord.SendBids"
 var a=<m:serverExec expr='W $$SENDBIDS^W4DLVORD' varName='PRM' varValue='prm' />
}

function PswOk()
{
  var ord=getCookie("DLVORD"+GetJB())
  //alert("ord="+ord)
  if ( ord == null || ord == undefined ) return
  setCookie("DLVORD"+GetJB(),"",0)

  if ( ord == "SENDBIDS" )
  {
    SendBids()
    return
  }

  var prm="w4dlvord.CheckBox;1;"+ord+";1"
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SETDLV^W4DLVORD(PRM)' varName='PRM' varValue='prm' />  

  GetId("chk"+ord).checked=true
}

function PswCnc()
{
  var ord=getCookie("DLVORD"+GetJB())
  if ( ord == null || ord == undefined ) return
  setCookie("DLVORD"+GetJB(),"",0)
  //alert("ord="+ord)
  var chkord=GetId("chk"+ord)
  if ( chkord == null || chkord == undefined ) return
  //alert("chkord="+chkord)
  chkord.checked=false
  ClrChLb(ord)
}

function ChangePsl()
{
 var prm="w4dlvord.ChangePsl;"+GetVl("psl")
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D SETPSL^W4DLVORD(PRM) W 1' varName='PRM' varValue='prm' />
}

function SubmPsl()
{
 var i,prm,prm1 ;
 var prm=GetVl("psl")
 if ( TAW() ) prm="-1" 

 if ( !TAW() )
 {
  if ( prm == '0' ) 
  {
    MsgA("CHOICECOURIER")
    return
  }
  <m:if expr='$$REHEV^W4PRM'>
   var prm1=GetVl("rehev")
   if ( prm1 == '0' )
   {
    MsgA("CHOICECAR")
    return
   }
   prm=prm+";"+prm1
  </m:if>
 }

 prm="w4dlvord.SubmPsl;"+prm
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D SNDORD^W4DLVORD(PRM) W 1' varName='PRM' varValue='prm' />

 <m:if expr='$$PRINT^W4MDPPC="L"'>
  hrf=self.location.href
  PutHrf("HRFBACK-S",hrf)
  to="w4pcdoc.jsp?JB="+GetJB()+"&FIRST=1&MKRTM=1"
  self.location.replace(to)
  return
 </m:if>

 var prm="w4dlvord.SubmPsl"
 var a=<m:serverExec expr='W $D(@$$^W4MAIN("TMPBIGTM"))' varName='PRM' varValue='prm' />
 a=Trim(a)
 if ( +a > 9 )
 {
  hrf=self.location.href
  PutHrf("HRFBACK-S",hrf)
  to="w4pcbigtm.jsp?JB="+GetJB()+"&FIRST=1"
  self.location.replace(to)
  return
 }

 /*
 var DlyOld=30000
 if ( Dly !==undefined && Dly !== null ) DlyOld=Dly
 Dly=500
 ShowList()
 Dly=DlyOld
*/

 var to=self.location.href
 setTimeout(function() { self.location.replace(to) } ,500)
}

function PayCash(ord)
{
 var prm="w4dlvord.PayCash;"+ord
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$PAYCASH^W4DLVORD(PRM)' varName='PRM' varValue='prm' />
 a=Trim(a)
 var ok=ParseTxt(a,";",1,1)
 var msg=ParseTxt(a,";",2,200)
 //alert("PayCash.a="+a)
 if ( ok == '1' ) 
  { GetId("paid"+ord).innerHTML=msg }
 else MsgI(msg)
}

function MapDlv()
{
  var hrf=self.location.href
  PutHrf("HRFVWDLV",hrf)
  var to="w4vwdlv1.jsp?JB="+GetJB()
  self.location.replace(to)
}

function Corr(ord)
{
  SaveScrollY(self,"DLVORD")

  var hrf=parent.location.href
  PutHrf("HREF-S",hrf)

  var to="w4detnotes.jsp?JB="+GetJB()+"&ORD=M"+ord+"&FIRST=1"
  self.location.replace(to)
}

function Back(msd)
{
  var prm="w4dlvord.Back"
  var a=<m:serverExec expr='D CLEAR^W4DLVORD W 1' varName='PRM' varValue='prm' />
  //alert("BACK")
  var hrf=self.location.href

  <m:if expr='$G(%ARG("FROMCSR"))'> 
   RestTmpOrd()
  </m:if>

  if ( BackHref("HREFDLV") ) return
  //if ( Back2HrfFirst("HREFDLV",self,"w3orddet.jsp") ) return
  self.location.replace(ToOrdDet())
}

function ChangeCursor(El)
{
  El.style.cursor="pointer"
} 

function ChangeOrdKind(el)
{
 var hrf=HrefWithoutFirst(self)
 hrf=HrefWithoutPrmS(hrf,"&ORDKIND")
 hrf=hrf+"&ORDKIND="+el.value
 //alert("hrf="+hrf)
 self.location.replace(hrf)
}

function ChangeSure(ord)
{
  var el=GetId("whosure"+ord)
  if ( !el ) return
  var sure=el.value
  var prm="w4dlvord.ChangeSure;"+ord+";"+sure
  //alert("prm="+prm)
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$CHNSURE^W4DLVORD(PRM)' varName='PRM' varValue='prm' />
  if ( +sure > 0 ) el.style.border=""
  if ( +sure == 0 ) el.style.border="solid 4px red "
}

function ShowList()
{
 clearTimeout(tOut)
 //self.location.reload()
 //if ( isNaN(Dly) ) Dly=30000 
 //alert("Dly="+Dly)
 tOut=setTimeout(function(){self.location.reload()},Dly)
}
 ;
function SelKindOrds()
{
 var vl=GetVl("kindords")
 var hrf=self.location.href
 hrf=HrefWithoutPrmS(hrf,"&KNDO")  
 hrf=hrf+"&KNDO="+vl
 //alert("hrf="+hrf)

 if ( vl !== "BIDTB" ) 
 {
  hrf=HrefWithoutPrmS(hrf,"&MKR")
  hrf=hrf+"&MKR=ALL"
  GetId("mkr").disabled=false
 } 

 if ( vl == "BIDTB" ) 
 {
  hrf=HrefWithoutPrmS(hrf,"&MKR")
  hrf=hrf+"&MKR=10"
  GetId("mkr").disabled=true
 } 

 self.location.replace(hrf)
}

function CallTo()
{
  var hrf=self.location.href
  hrf=HrefWithoutPrmS(hrf,"&CALLTO")
  hrf=HrefWithoutPrmS(hrf,"&MKBL")
  hrf=HrefWithoutPrmS(hrf,"&BUSPRV")
  hrf=HrefWithoutPrmS(hrf,"&MEDAT")
  hrf=HrefWithoutPrmS(hrf,"&ADDAT")
  hrf=HrefWithoutPrmS(hrf,"&CALLTOORD")

  var ind
  var nm=document.getElementsByName("callto")
  if ( nm[0].checked ) {ind=1}
  else {ind=2}

  hrf=hrf+"&CALLTO="+ind
  var mkbl=GetVl("mkbl")
  if ( +mkbl > 0 )
  {
    hrf=hrf+"&MKBL="+mkbl
  }

  hrf=hrf+"&BUSPRV="+GetVl("busprv")

  self.location.replace(hrf)
}

function SearchText()
{
 BOSearch("","")
}

function OnLoad()
{
 //alert("OnLoad")
 SetScrollY("DLVORD")

 var prm="w4dlvord.OnLoad"
 var a=<m:serverExec expr='D KILLDLV^W4DLVORD W 1' varName='PRM' varValue='prm' />  

 SetDly()
 <m:if expr='$$DISPATH^W4DLVORD!$$SNDKTC^W4DLVORD' >
  //tOut=setTimeout(function(){ShowList()},Dly)
  ShowList()
 </m:if>
}

function OnUnload()
{
}

</script>
</head>

<body onLoad="OnLoad()" onKeyPress="OnKeyPress(event)">

 <%@ include file="w1toltip.jsp" %>

 <m:if expr='($G(%ARG("VW"))=1)=0' >
  <table class="hdvw" width="100%" border="1">
   <tr>
    <td dir="<m:out expr="$$^%W1DIR" />">
    <span style="font-size:<m:out expr='$$^W3FSZ(12)' />" >
     <m:out expr='$$H2U^%L1FRM($$^W3MSDG(+$$GETP^%W1PRM("MSD")))' /> : 
    </span>
    <m:out expr='$$^%W1DICT($$HD^W4DLVORD)' />
    </td>
   </tr>
  </table>
 </m:if>

<m:exec expr="D ^W4DLVORD(4)" />

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
</m:session>
</body>
</html>



























