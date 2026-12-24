
<html>
<!--  ----------- w4payfn.jsp ------------- -->      
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W4PAYFN" D ^%W1ARG D ^W4CSS D KILL^%W1PRM("EMVARM")' /> 
<m:exec expr='S EEFROM="W4PAY" D KILL^W4TMPPAY D KILL^%W1PRM("VT"),KILL^%W1PRM("NP"),KILL^%W1PRM("ER"),KILL^%W1PRM("MAXTIP")' />

<script>
<%@ include file="w1procg.jsp" %>
<%@ include file="w4proc.jsp" %>
<%@ include file="w4askpsw.jsp" %>
<%@ include file="w3calc.jsp" %>
<%@ include file="w4opt1.jsp" %>
<%@ include file="w4digit.jsp" %>

function MsgI(Txt,Prm,Style,wd,hg,left,top,kind)
 {
  var win=parent.vw
  var id="ifrmsg"
  MsgIfr(win,id,Txt,Prm,Style,wd,hg,left,top,kind)
 }

function MsgClose()
 {
   parent.vw.document.getElementById("ifrmsg").style.visibility = "hidden"
   return true
 }

function PrintCopy(det)
{
 var prm="w4payfn.PrintCopy;"+det
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$TV^W4PCHB(PRM)' varName='PRM' varValue='prm' />
 if ( a== 1)
  { MsgI("INVOICEPRINTED");
    return;
  }
}

function PrintInvoicesForCust(ord,origonly)
{
 if ( typeof origonly == 'undefined' ) origonly='0' 
 var prm="w4payvw.PrintInvoicesForCust;"+ord+";"+origonly
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D ^W4HB2LK(PRM) W 1' varName='PRM' varValue='prm' />
 MsgI("INVOICEPRINTED")
}

function PrintInvoice()
{
 //alert("PrintInvoice")
 var prm="w4payfn.PrintInvoice;1"
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) S HSBENG=1  W $$TV^W4PCHB(PRM)' varName='PRM' varValue='prm' />
 if ( a== 1)
  { MsgI("INVOICEPRINTED");
    return;
  }

}

function CallPay(vt,yad)
{
 if ( typeof yad == 'undefined' ) yad='0'

 var prm=""

 var tbauto=true

 <m:if expr='($D(@$$^W4PRM@("10BIS"))=11)=0' >
 tbauto=false
 if ( vt == 10 ) vt='4TB'
 </m:if>

 //alert("w4payfn.CallPay.vt="+vt+"  tbauto="+tbauto )

 if ( vt !== 4 && vt !==8 && vt !== 10 && vt !== 11 )
 {
  prm="w4payfn.CallPay;"+vt
  var vl=<m:serverExec expr='N VT S VT=$$^W4PRMSRV(PRM) D PREPVT^W4PAYFN(VT) W 1' varName='PRM' varValue='prm' />
 }

 if ( vt == 4 || vt == '4TB')
 {
  prm="w4payfn.CallPay1;"+vt
  var vl=<m:serverExec expr='N VT S VT=$$^W4PRMSRV(PRM) D INITASR^W4PAYKB W 1' varName='PRM' varValue='prm' />
  vt = 4
 }

 if ( vt == 10 )
 {
  prm="w4payfn.CallPay1;"+vt
  var vl=<m:serverExec expr='N VT S VT=$$^W4PRMSRV(PRM) D INITTB^W4PAYKB W 1' varName='PRM' varValue='prm' />
 }

 var vz
 if (vt==4) { vz="CUST" }
 else if (vt==8)
  {
   vz="HOW"
   <m:if expr='$$NOBONUS^WV' >
    PutHrf("HRFWVPOP","w4pay.jsp?JB="+GetJB())
    prm="w4payfn.CallPay2"
    var vz=<m:serverExec expr='W $$VCACT^W4PAYKB' varName='PRM' varValue='prm' />
    vz=Trim(vz)
    parent.location.replace("w4card.jsp?JB="+GetJB()+"&VP=VCARD&VZ="+vz+"&HD=VCPAYMENT")
    return
   </m:if>
  }
 else if (vt == 82) // --  BONUS VC FOR SUPER
  {
   PutHrf("HRFWVPOP","w4pay.jsp?JB="+GetJB())
   prm="w4payfn.CallPay3"
   var vz=<m:serverExec expr='W $$VCSUPBON^W4PAY' varName='PRM' varValue='prm' />
   vz=Trim(vz)

   if ( vz.indexOf("ER;") > -1 )
   {
     var er=ParseTxt(vz,";",2,2)
     MsgI(er)
     Sleep(2)
     return
   } 

   parent.location.replace("w4card.jsp?JB="+GetJB()+"&VP=VCARD&VZ="+vz+"&HD=VCPAYMENT")
   return
  }
 else if (vt==11) { vz="RCPNMB" }
 else if (vt==13 || vt == 14)  // -- BLogic
 {
  if ( vt == 13 ) { vz="CARD" }
  else { vz="SUM" }
 } 

 else if (vt==3 && yad == "1") { vz="SUMCAJ" }

 <m:if expr='$$MATB^W4PRM'>
 else if ( vt == "1" ) { vz = "SUMMTB" }
 </m:if>

 else { vz="SUM" }

 var to="w4pay.jsp?JB="+GetJB()+"&VT="+vt+"&VZ="+vz
 //alert("w4payfn.CallPay.to="+to)

 parent.location.replace(to)
}


function Cash()
{
  CallPay(1)
}

function Check()
{
  var prm='w4payfn.Check'
  var a=<m:serverExec expr='W $$TSTCHK^W4PAYKB' varName='PRM' varValue='prm' />

  if ( a == 'PSW' )
   {
    self.location.replace("w4chkpsw.jsp?JB="+GetJB()+"&LVL=2&VT=2")
    return
   }

  if ( a !== 'OK' )
   { 
     MsgI(a);
     return;
   }
  CallPay(2)
}

function KashCash()
{
 CallPay(9)
}

function MvBank()
{
  self.location.replace("w4chkpsw.jsp?JB="+GetJB()+"&LVL=2&VT=2.5")
  return
}

function CredCard()
{
  CallPay(3)
}

function CredCardOut()
{
  CallPay(3,1)
}

function Credit()
{
  <m:if expr='$G(@$$^W4PRM@("ASRPSW"))'>
   AskPsw('2','2px','<m:out expr='$$^W4KF(60)'/>px','<m:out expr='$$^W4KF(250)'/>px')
   return
  </m:if>

  CallPay(4)
}

function PswOk()
{
 CallPay(4)
}

function Cibus()
{
  CallPay(7)
}

function ValueCard(VC)
{
  if ( typeof VC == 'undefined' ) VC="VALUECARD"
  var prm=8
  if ( VC == 'BONUSVC' ) prm = 82
  CallPay(prm)
}

function Tenbis()
{
  CallPay(10)
}

function MultyPass()
{
 var hrf=HrefWithoutFirst(parent)
 PutHrf("HRFMPPAY",hrf)
 var prm="w4payfn.MultyPass"
 var a=<m:serverExec expr='D ^WMINIT D SET^WMPARAM("ORD","PAY") W 1' varName='PRM' varValue='prm' />
 var to="wmcard.jsp?JB="+GetJB()+"&FIRST=1&PAY=1"
 parent.vw.location.replace(to)
 to="w3stam.jsp?JB="+GetJB()
 self.location.replace(to)
}

function GiftCoupon()
{
  CallPay(11)
}

function BLPay()
{
  var hrf="w4pay.jsp?JB="+GetJB()
  PutHrf("HRFBLPAY",hrf)

  CallPay(13)
}

function BLPayNkd()
{
  var hrf="w4pay.jsp?JB="+GetJB()
  PutHrf("HRFBLPAY",hrf)

  CallPay(14)
}

function CouponPhone()
{
  var hrf="w4pay.jsp?JB="+GetJB()
  PutHrf("HRFCP",hrf)

  CallPay(15)
}

function AskCustName()
{
 var to="w4cusdet.jsp?JB="+GetJB()+"&VP=CUSDET&VZ=PAY&FIRST=1&WIDTH=40"
 parent.vw.location.replace(to)
 self.location.replace("w3stam.jsp?JB="+GetJB())
}

function Invoice()
{
  var prm='w4payfn.Invoice'
  <m:serverExec expr='W $$INVOICE^W4PAYKB' varName='PRM' varValue='prm' />
  
  var prm="w4payfn.Sbm;MAXHMK;SUM"
  //alert("prm="+prm)
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D CRORD^W4CARDVW(PRM) W 1' varName='PRM' varValue='prm' />
  var to="w4pay.jsp?JB="+GetJB()+"&FIRST=1"
  parent.location.replace(to)
  return
}

function Discount()
{
  self.location.replace("w4chkpsw.jsp?JB="+GetJB()+"&LVL=H&VT=6&WD=90%")
}

function DiscPercent()
{
  var prm="DiscPercent;"
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$PUTDISCPRC^W4PAYFN' varName='PRM' varValue='prm' />
  a=Trim(a)
  if ( a !== '1' )
  {
   MsgI(a)
   Sleep(2)
  } 
  parent.location.reload()
}

function ToCusName(prm)
{
 //alert("w4payfn.ToCusName.prm="+prm)
 parent.vw.ToCusName(prm)
}

function Back()
{
  //alert("w4payfn.back")
  parent.fn.location.replace("w4payfn.jsp?JB="+GetJB())
  parent.vw.location.replace("w4payvw.jsp?JB="+GetJB())
}

function EndLoadCard()
{
 var ord=GetPrmOrd()
 
 if ( +ord < 0 && !PartBill(ord) )
 { 
   var itra=+Clear(GetRkvOrd(ord,"ITRA"))
   var tshl=+Clear(GetRkvOrd(ord,"TSHL"))
   //alert("EndLoadCard: itra="+itra+" tshl="+tshl)
   //if ( tshl>0 && itra == 0 ) return true
   if ( itra == 0 ) return true // *** LEV 31/07/16
 } 
 return false
}

function Misc()
{
 var hrf=HrefWithoutFirst(self)
 hrf=HrefWithoutPrmS(hrf,"&MISC")
 hrf=hrf+"&MISC=1"
 self.location.replace(hrf)
}

function Stam() 
{
}

function Exit2Pay()
{
 var hrf=HrefWithoutFirst(self)
 hrf=HrefWithoutPrmS(hrf,"&MISC")
 hrf=hrf+"&MISC=0"
 self.location.replace(hrf)
}

function Exit()
{
  var to,prm
  var ord=GetPrmOrd()
  var prm="w4payfn.Exit"

  <m:if expr='$$GETP^%W1PRM("W4OPT")="POPSH"&$$GETP^%W1PRM("TLDFLT")&($$ITRA^W4HZMST($$GETP^%W1PRM("HZM"))>0)'>
   var prm=""
   var a=<m:serverExec expr='W $$^W4HZDEL($$GETP^%W1PRM("HZM")) W 1' varName='PRM' varValue='prm' />
  </m:if>

  var a=<m:serverExec expr='D KILL^%W1PRM("DIV"),KILL^%W1PRM("TLDFLT"),KILL^%W1PRM("HSBPOS") W 1' varName='VRM' varValue='prm' />

  //alert("vpload="+VPLOAD())

  if ( Ashram() )
  { 
   ExitAshram()
   return
  }

  <m:if expr='$$GETP^%W1PRM("W4OPT")="POPSH"'>
   var prm=""
   var a=<m:serverExec expr='D KILL^%W1PRM("W4OPT") W 1' varName='PRM' varValue='prm' />
   BackHref("HRFOPT",parent)
   return
  </m:if>

  var a=<m:serverExec expr='D KILL^%W1PRM("W4OPT") W 1' varName='PRM' varValue='prm' />

  if ( EndLoadCard() ) // -- end of payments if ord < 0
  {
   prm="w4payfn.Exit;"+VPLOAD()
   //alert("EndLoadCard.prm="+prm)
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SNDLOAD^W4PAYFN(PRM)' varName='PRM' varValue='prm' />
   a=Trim(a)
   //alert("w4payfn.Exit. a="+a)

   var err=ParseTxt(a,"\\",1,1)
   if ( err == "ERR" || err == "ERRCD" )
   {
     var err2=ParseTxt(a,"\\",2,2)
     var err3=ParseTxt(a,"\\",3,3)
     if ( err == "ERRCD" ) MsgI(err2)
     if ( err == "ERR" ) MsgI("<!>"+err2 + " " +err3 )
     Sleep(2)
   }

   if ( err !== "ERR" && err !== "ERRCD" )
   {
    if ( VPLOAD() == "WMCARD" && err !=="0" && err !=="OK" )
    {
     var err2=ParseTxt(a,"\\",2,2)
     var err3=ParseTxt(a,"\\",3,3)
     MsgI("<!>"+err2 + " " +err3 )
     Sleep(3)
    }

    var er1,er2,er3
    er1=ParseTxt(a,";",1,1)
    er2=ParseTxt(a,";",2,2)
    er3=ParseTxt(a,";",3,3)

    if ( er1 == 'ER' )
    {
     MsgI(er2,er3)
     Sleep(2)
     //return
    }
   }

   <m:if expr='$$^W4ASHRAM'>
    BackHref("HRFA",parent)
    return
   </m:if>
   
   if ( VPLOAD() =="GCOUP" || VPLOAD() == "GCOUPA" || VPLOAD() == 'ADVPAY' )
   {
    BackHref("HRFOPT",parent)
    return
   }
   
   if ( VPLOAD() == "WBCARD" )
   {
    var to="wbshow.jsp?JB="+GetJB()+"&HD=BALANCEAFTERLOADING&NOBACK=1&PROC=WbFullBack()"
    parent.location.replace(to)
    return
   }

   if ( VPLOAD() == "WMCARD" )
   {
    var prm='w4payfn.Exit-WMCARD'
    var a=<m:serverExec expr='N MPLOD S MPLOD="" W $$^WMGETINF' varName='PRM' varValue='prm' />
    var to="wmshow.jsp?JB="+GetJB()+"&HD=BALANCEAFTERLOADING&NOBACK=1&PROC=WmFullBack()"
    parent.location.replace(to)
    return
   }

   if ( VPLOAD() == "MAXHMK" )
   {
    var prm="w4payfn.Exit-MAXHMK"
    var a=<m:serverExec expr='D RESTHZM^W4OPT W 1' varName='PRM' varValue='prm' />
    var to="w4ordvw.jsp?JB="+GetJB()+"&ORD="+GetPrmOrd()+"&FIRST=1"
    //alert("to="+to)
    parent.location.replace(to)
    return
   }


   var hrf="w4cardvw.jsp?JB="+GetJB()
   
   if ( VPLOAD() =="VCARD" )
   {
     hrf=hrf+"&VP=VCARD&VZ=LOADC"
     if ( er1 == 'OK' ) { hrf=hrf+"&MSG=DONEOK" }
     else { hrf=hrf+"&MSG="+er2 }
   }

   //alert("Exit. hrf="+hrf)
   parent.location.replace(hrf)

   return
  }   // ------------------------ EndLoadCard  ---------------------

  var to 

  if ( PartBill(ord) )
  {
    ReturnToPay()
    return
  }

  if ( !OrderHasParts(ord) && !PartBill(ord) )
  {
   PrintInvoicesForCust(ord,1)
  }


  prm='w4payfn.Exit'
  //alert("prm="+prm)
  var cl=<m:serverExec expr='N HZM,OK,A D KILL^%W1PRM("HSBPOS") S HZM=+$$GETP^%W1PRM("HZM"),OK=0 S:+$$^W4CLOSE(HZM)!(+$$ITRA^W4HZMST(HZM)=0) OK=1 S NMB=+$$NMB^W4HZMST(HZM) D CLEARPOS^W4KLFL W OK' varName='PRM' varValue='prm' />
  cl=Trim(cl)

  <m:if expr='$$^W6' >
   if ( +cl == 0 ) // -- shulam helki
   {
    ToKioskOrder()
    return 
   }
   parent.location.replace("w4hzgmlz.jsp?JB="+GetJB())
   return
  </m:if>

  //alert("cl="+cl)
  <m:if expr='+$$GETP^%W1PRM("CLSDAY")'>
   BackHref("HRF",parent)
   return
  </m:if>

  if ( +cl == 0 ) // -- shulam helki
  {
   var toTable="<m:out expr='$S($$POS^W4MTAW!$$TOITEMS^W4PAYFN:2,$$MGR^W4KOTMLZ!$$TOTABLES^W4PAYFN:1,1:0)' />"
   if ( toTable =='2' ) // -- to order
   {
    to="w4menu.jsp?JB="+GetJB()+"&NMB=<m:out expr='$$GET^%W1PRM("NMB")' />&FIRST=1"
    parent.location.replace(to)
    return 
   } 

   var to="w4ordvw.jsp?JB="+GetJB()+"&ORD=<m:out expr='$$GETP^%W1PRM("HZM")' />&FIRST=1"
   parent.location.replace(to)
   return 
  }

  var prm='w4payfn.Exit;'
  var a=<m:serverExec expr='D ^W4KORD(JB) W 1' varName='PRM' varValue='prm' />

  //alert("w4payfn.dlvweb="+dlvweb)
  var dlvweb='<m:out expr='$$GETP^%W1PRM("DLVWEB")' />'
  var opnwnd=getCookie("OPNWND"+GetJB())
  //alert("Exit.1")
  if ( opnwnd == null || opnwnd == undefined ) opnwnd="0"

  if ( dlvweb !=="" || opnwnd == "1" )
  {
   //window.parent.parent.postMessage("CLOSEIFR",dlvweb)
    setCookie("OPNWND"+GetJB(),"",0)
    parent.close()
    return
 
  }

  setCookie("OPNWND"+GetJB(),"",0)

  <m:if expr='$$DLV^W4DLVCSR&$$GETP^%W1PRM("ORDDET")'>
   //alert("Exit-w3orddet")
   var pp=parent.parent

    <m:if expr='$$^W4HUZ'>
     ExitHuz() 
     return
    </m:if>

   if ( ParentParent() )
   { 
    pp.location.replace(OrdDetFirst())
   }
   else
   {
    parent.location.replace(OrdDetFirst())
   }
   return 

  </m:if>
  
  if ( ParentParent() )
  {
   //alert("ParentParent")
   var prm='w4payfn.Exit;'+ord
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D KILL^%W1PRM("WIN") W +$$GETP^%W1PRM("SAVEORD")' varName='PRM' varValue='prm' />
   a=Trim(a)

   //alert("Exit.a="+a)

   if ( (+a < 1 || <m:out expr='+$$GETP^%W1PRM("VIEW")' /> > 0) && typeof (parent.parent.ifrHide) == 'function' )
   {
    //alert("w4payfn.Exit.WIN0")
    parent.parent.ifrHide("MUST",'ifr')
   }
   else
   {
     //alert("w4payfn.Exit.WIN1")
     if ( BackHref("HREF",parent.parent) ) return
     if ( typeof (parent.parent.ifrHide) == 'function' )
     { parent.parent.ifrHide("MUST",'ifr') }
   } 
   return
  }

  if ( VPLOAD() =="GCOUP" || VPLOAD() == "GCOUPA" || VPLOAD() == 'ADVPAY' )
  {
    BackHref("HRFOPT",parent)
    return
  }

  if ( OrderHasParts(ord) )
  {
    to="w4ordvw.jsp?JB="+GetJB()+"&ORD="+ord+"&FIRST=1"
    //alert("to="+to)
    parent.location.replace(to) 
    return
  } 

  <m:if expr='$$MGR^W4KOTMLZ' >
   if ( BackHref("HRF",parent) ) return
  </m:if>

  //alert ( " Exit ? ")
  if ( BackHref("HREFLS",parent) )
  {
    //alert("Exit-HREFLS")
    return 
  }

  if ( BackHref("HREF",parent) )
  {
   //alert("Exit-HREF")
   return ;
  }

  <m:if expr='$$MNCUR^W4PRM&($$MGR^W4KOTMLZ($$GET^%W1PRM("MLZR"))=0)' >
   //alert("Exit-w4hzgsh")
   parent.location.replace("w4hzgmlz.jsp?JB="+GetJB()+"&NEW=1")
   return
  </m:if>


  <m:if expr='$$POS^W4MTAW!$$SCANER^W4HZTFR!$$TOITEMS^W4PAYFN'>
   //alert("Exit-w4menu")
   parent.location.replace("w4menu.jsp?JB="+GetJB()+"&NMB=<m:out expr='$$GET^%W1PRM("NMB")' />&NEW=1&FIRST=1")
   return 
  </m:if>

   
  <m:if expr='$$TOTABLES^W4PAYFN!$$MGR^W4KOTMLZ($$GET^%W1PRM("MLZR"))' >
   //alert("Exit-w4hzgsh")
   parent.location.replace("w4hzgsh.jsp?JB="+GetJB()+"&NEW=1")
   return 
  </m:if>
   
  //alert("Exit-w4hzgmlz")
  var to=GoHome4()
  var pp=parent.parent
  if ( pp !== null && pp !== undefined )
  {
   pp.location.replace(to)
   return
  }

  parent.location.replace(to)
}


function VPLOAD()
{
 var prm="w4payfn.VPLOAD"
 var a=<m:serverExec expr='N A S A=$$GETP^%W1PRM("VPLOAD") S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
 a=Trim(a)
 return a
}

function VZLOAD()
{
 var prm="w4payfn.VZLOAD"
 var a=<m:serverExec expr='W $$GET^%W1PRM("VZLOAD")' varName='PRM' varValue='prm' />
 return a
}

function TipMzm()
{
 PutHrf("HRFM","w4pay.jsp?JB="+GetJB()+"&FIRST=1")
 var to="w4tipmz3.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GET^%W1PRM("MSD")' />&FIRST=1"
 parent.location.replace(to)
}

function RestEMV()
{
  var prm="w4opt.RestEMV"
  var a=<m:serverExec expr='W $$RESTEMV^W4OPT' varName='PRM' varValue='prm' />
  if ( a !=='0' ) { MsgI("ERROR "+a) ; return }
  MsgI("DONE")
  parent.location.replace("w4pay.jsp?JB="+GetJB())
}

function Sbm()
{
 var rkvl=GetVl("rkvid")

 var prm="w4payfn.Sbm;"+rkvl
 var errtz=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$^W4TZ(PRM)' varName='PRM' varValue='prm' />
 errtz=Trim(errtz)
 if ( errtz == '0' || rkvl == "" ) 
 {
   MsgA("TZWRONG")
   GetId("rkvid").focus()
   return
 }

 var prm="w4payfn.Sbm-1;"+rkvl
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$PUTOPRTZ^W4PAYFN(PRM)' varName='PRM' varValue='prm' />
 //alert("a="+a)
 var hrf=parent.location.href
 parent.location.replace(hrf)
}

function Cnc()
{
  Exit()
}

function OnLoad()
{
  var prm="w4payvw.OnLoad-hbmas"
  var a=<m:serverExec expr='W $$ERHBMAS^W4PAYVW' varName='PRM' varValue='prm' />
  //alert("w4payfn.Onload.a="+a)
  a=Trim(a)
  var ermas=ParseTxt(a,"*",1,1)  
  var ermasmsg=ParseTxt(a,"*",2,2)  
  var hb=ParseTxt(a,"*",4,4)  
  
  if ( !isNaN(ermas) )
  {
    if ( ermas == 422 || ermas == 432 ) // -- HOSER TZ SHEL LAKUAH
    {
     var to="w4vvtz.jsp?JB="+GetJB()+"&FIRST=1&CODDOC=HMK&HB="+hb
     CallIfr(to,"ifr",self,100,"90%","90%","2%","5%")
     return 
    }

    if (+ermas > 0 && +ermas !==200 )
    {
      MsgA("HBMASERROR",ermas+"<>"+ermasmsg)
    }
  }

 <m:if expr='$$GETP^%W1PRM("HZM")>0&(+$$GETP^%W1PRM("HSBPOS")=0)&$$ASKHBMDP^W4OPT&(+$$^W4CLOSE(+$$GETP^%W1PRM("HZM"))=0)'>
   var to="w4choiceprn.jsp?JB="+GetJB()+"&HSB=1&FIRST=1&FUNC=parent.location.reload()"
   CallIfr(to,"ifr",self,100,"90%","90%","2%","5%")
   return
 </m:if>

 var prm="w4payfn.OnLoad"
 var nomlkh=<m:serverExec expr='N A S A=$$HBMKRBIG^W4PAYFN D:+A=1 PUT^%W1PRM("MKRYD",$P(A,";",2)_"HB") W A' varName='PRM' varValue='prm' />
 nomlkh=Trim(nomlkh) 
 //alert("nomlkh="+nomlkh)
 var res=ParseTxt(nomlkh,";",1,1)

 if ( res == '1' ) // -- hadpasa le madpeset gdola
 {
  var nom=ParseTxt(nomlkh,";",2,2)
  var lkh=ParseTxt(nomlkh,";",3,3)
  var hrf="w4pay.jsp?JB="+GetJB()
  PutHrf("HRFHB-S",hrf)
  var to="w4lhbvw.jsp?JB="+GetJB()+"&NOM="+nom+"&LKH="+lkh+"&PRINT=1"
  parent.location.replace(to)
  return
 }

 <m:if expr='$$CLOSEBACK^W4PRM!$$FAST^W4MTAW($$GETP^%W1PRM("NMB"))'>
 var mainhref=parent.location.href

 if ( mainhref.indexOf("&ORD=") == -1 ) 
 {
  //var cls="<m:out expr='+$$^W4CLOSE(+$$GET^%W1PRM("HZM"))' />"
  var cls=<m:serverExec expr='N ITRA,HZM S HZM=+$$GETP^%W1PRM("HZM") S ITRA=+$$ITRA^W4HZMST(HZM) W $S(ITRA=0:1,1:0)' varName='PRM' varValue='prm' />
  cls=Trim(cls)
  //alert("w4payfn.cls="+cls)
  <m:if expr='+$G(@$$^W4PRM@("NOPAYBCK"))=0'>
  if ( cls =='1' )
  {
   var odef="<m:out expr='+$$ODEF^W4HZMST($$GET^%W1PRM("HZM"))' />"
   if ( +odef == 0 ) { Exit() ; return }
   var dly=+'<m:out expr='$G(@$$^W4PRM@("ODEFDLY"),5)' />' 
   if (isNaN(dly)) dly=5
   dly=dly*1000
   setTimeout("Exit()",dly)
  }
  </m:if> 
 }
 </m:if>

}

</script>
</head>

<body onLoad="OnLoad()" style="height:100%;overflow:hidden">

<m:exec expr='D ^W4PAYFN' />

<iframe name="ifr" id="ifr" class="ifr"></iframe>
</m:session>

</body> 
</html>


















































































