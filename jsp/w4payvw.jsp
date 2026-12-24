<html>
<!--  --------------------- w4payvw.jsp ------------ -->
<head>

<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S EEFROM="W4PAYVW" D ^%W1ARG,^W3CSS,^W4CSS' /> 

<style>
#tbpaym td { 
 color:<m:out expr='$$^W4GETCLR("TBPAYMFG","black")' />
} 
</style> 

<script>
/* ------------------------------------------------------------------
 Payment CreditCard: w4paykb : VZ=SUM VT=3
                     w4payvw
     
    if END=1 ! DOP --> PayCA() ( from script W4PAYVW ) -->
       ( DOP - ZAPROS DOP REKV POSLE OSHIBKI ( 3,17,57,58,59,166 ) )
     in iframe1:
       w4payc.jsp --> D  ^W4PAYC --> ^W4PAYCA ( background, zIndex=-10)
       if receipt --> D ^W4PAYCB --> ^W4PAYCBA
     in iframe2
       w4paycamsg.jsp -> WaitAns() in loop (waiting for answer from ^W4PAYCA
        onClose -> MsgCaClose() - iframes invisible & back
---------------------------------------------------------------------- */

<%@ include file="w1procg.jsp" %>
<%@ include file="w4proc.jsp" %>

function Cust()
{
  return "<m:out expr='$$GET^%W1PRM("LKH")' />"
}

function MsgClose()
{
  //alert("msgclose")
  document.getElementById("ifrmsg").style.visibility = "hidden"

  var waitcash=localStorage.getItem("waitcash")
  if ( waitcash !== null )
  {
   var yes=confirm(Txt4Msg("AREYOUSURE"))
   if ( !yes ) return
   localStorage.setItem("waitcash",0) ; console.log("w4payvw.MsgClose.waitcash=0")
  }
}

function CancelCA()
{
 var prm="w4payvw.CancelCA"
 var a=<m:serverExec expr='N A S A=$$BITLAST^W4PAYCA S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
 //alert("w4payvw.CancelCA.a="+a)
 var res=ParseTxt(a,";",2,2)
 var res1=ParseTxt(a,";",3,3)
 if ( res == "000" ) return true
 return false  
}

function procDialNo()
{
      if ( CancelCA() )
      {
        MsgA("ACTIONCANCELLED")
      }
      else
      {
        MsgA("CANCELINGERROR")
      }
      MsgCaClose('0')
      return
}

function procDialYes(prm)
{
  MsgCaClose(prm)
}

function ToCusName(prm)
{
 var tocusn=ParseTxt(prm,";",1,3)
 var vl=ParseTxt(prm,";",4)

 var to="w4abc.jsp?JB="+GetJB()+"&TOCUSNAME="+tocusn+"&SHID=TOCUSNAME&TXT=~~<m:out expr='$$CLWEB^%L1FRM($$TV^%W1DICT($$^%W1LNG,"TOCUSNAME"))' />&VL="+vl+"&ABC=1&FIRST=1"
 //alert("to="+to)

 var href=HrefWithoutFirst(self)
 PutHrf("HRFVW",href)
 self.location.replace(to) 
}

function PswCusName(tocusn)
{ 
 setCookie("PRMCUSNAME"+GetJB(),tocusn,1)
 
 var to="w4chkpsw.jsp?JB="+GetJB()+"&LVL=2"
 CallIfr(to)
}

function PswOk(lvl)
{
 if ( typeof lvl == "undefined" ) lvl=""

 if ( lvl == "PSWDELPY" ) 
 {
  MsgOK()
  return
 }

 if ( lvl == "DELPARTPSW" ) 
 {
  var prm="w4payvw.PswOk"
  var a=<m:serverExec expr='W $$DELPART^W4PAYVW' varName='PRM' varValue='prm' />
  a=Trim(a)
  //alert("DELPART. a="+a)
  if ( a == '1' ) MsgI("DONE")
  if ( a !== '1' ) MsgI(a) 
  Sleep(2)
  var to="w4ordvw.jsp?JB="+GetJB()+"&ORD="+GetPrmOrd()+"&FIRST=1"
  parent.location.replace(to)
  return
 }

 var tocusn=getCookie("PRMCUSNAME"+GetJB())
 if ( tocusn == null || tocusn == undefined ) return
 setCookie("PRMCUSNAME"+GetJB(),"",0)
 if ( tocusn == "" ) return
 ToCusName(tocusn)

}

function Back()
{
 <m:if expr='$G(%ARG("VW"))="ORD"'>
  parent.ifrHide("MUST","ifr")
  return
 </m:if>

 if ( Ashram() ) { ExitAshram() ; return }
  
 <m:if expr='$$^W4CBFROM' >
  var to="w4lcbcr.jsp?JB="+GetJB()+"&LKH="+Cust()
  parent.location.replace(to)
  return
 </m:if>
 
 parent.fn.ShowPage(0)
}

function PaymDetails(vt)
{
 var prm=escape(HrefWithoutFirst(self))
 //alert("prm="+prm)
 var a =<m:serverExec expr='D PUT^%W1PRM("HREF",PRM) W 1' varName='PRM' varValue='prm' />
 self.location.replace("w4payvw.jsp?JB="+GetJB()+"&VT="+vt+"&VZ=SHOWONLY&SHOW=1")
 parent.fn.location.replace("w4paykb.jsp?JB="+GetJB()+"&VT="+vt+"&VZ=SHOWONLY&SHOW=1")
}

function CashDetails()
{
 self.location.replace("w4payvw.jsp?JB="+GetJB()+"&VT=1&VZ=SHOW&SHOW=1")
 parent.fn.location.replace("w4paykb.jsp?JB="+GetJB()+"&VZ=SHOW&SHOW=1")
}

function CheckDetails()
{
 self.location.replace("w4payvw.jsp?JB="+GetJB()+"&VT=2&VZ=SHOW&SHOW=1")
 parent.fn.location.replace("w4paykb.jsp?JB="+GetJB()+"&VZ=SHOW&SHOW=1")
}

function CrCardDetails()
{
 self.location.replace("w4payvw.jsp?JB="+GetJB()+"&VT=3&VZ=SHOW&SHOW=1")
 parent.fn.location.replace("w4paykb.jsp?JB="+GetJB()+"&VZ=SHOW&SHOW=1")
}

function CreditDetails()
{
 parent.location.replace("w4pay.jsp?JB="+GetJB()+"&VT=4&VZ=SHOW&SHOW=1")
 return

 self.location.replace("w4payvw.jsp?JB="+GetJB()+"&VT=4&VZ=SHOW&SHOW=1")
 parent.fn.location.replace("w4paykb.jsp?JB="+GetJB()+"&VZ=SHOW&SHOW=1")
}

function DiscDetails()
{
 self.location.replace("w4payvw.jsp?JB="+GetJB()+"&VT=6&VZ=SHOW&SHOW=1")
 parent.fn.location.replace("w4paykb.jsp?JB="+GetJB()+"&VZ=SHOW&SHOW=1")
}

var oldbc

function ConfirmDel(vt,ind,nom)
{
 var yes=confirm(Txt4Msg("AREYOUSUREWANTDELPAYMENT?"))
 if ( !yes ) return
 var t=GetId("tbpaym")
 if ( t == null || t == undefined ) return
 var tr=GetId("trpaym"+nom)
 if ( tr == null || tr == undefined ) return
 var nrow=tr.rowIndex
 if ( nrow == null ) return

 oldbc = t.rows[nrow].style.backgroundColor
 t.rows[nrow].style.backgroundColor="yellow"

 var prm=vt+";"+ind+";"+nom+";"+oldbc
 setCookie("W4PAYDELP"+GetJB(),prm,1)

 var to="w4chkpsw.jsp?JB="+GetJB()+"&LVL=PSWDELPY"
 CallIfr(to,"ifr")
 return
}

function MsgOK()
{
 var prm=getCookie("W4PAYDELP"+GetJB())
 if ( prm == null || prm == undefined ) return
 setCookie("W4PAYDELP"+GetJB(),"",0)
 //alert("MsgOK. prm="+prm)
 var vt=ParseTxt(prm,";",1,1)
 var ind=ParseTxt(prm,";",2,2)
 var nom=ParseTxt(prm,";",3,3)
 oldbc=ParseTxt(prm,";",4,4)
 DelPaym(vt,ind,nom)
}

function MsgCancel()
{
 GetId("ifrmsg").style.visibility="hidden"

 var prm=getCookie("W4PAYDELP"+GetJB())
 if ( prm == null || prm == undefined ) return
 setCookie("W4PAYDELP"+GetJB(),"",0)

 var nom=ParseTxt(prm,";",3,3)
 oldbc=ParseTxt(prm,";",4,4)

 var t=GetId("tbpaym")
 if ( t == null || t == undefined ) return
 var tr=GetId("trpaym"+nom)
 if ( tr == null || tr == undefined ) return
 var nrow=tr.rowIndex
 if ( nrow == null ) return

 t.rows[nrow].style.backgroundColor=oldbc

 GetId("ifrmsg").src=""

}


function ShowError(vt,nom)
{
 var fr=document.getElementById("ifrcmnt")
 fr.style.left="<m:out expr='$$^W4KF(300)'/>px"
 fr.style.width="<m:out expr='$$^W4KF(350)' />px"
 fr.style.height="<m:out expr='$$^W4KF(420)' />px"
 fr.style.top="5px"
 fr.style.zIndex=100
 fr.style.backgroundColor="white"
 var to="w4shower.jsp?JB="+GetJB()+"&VT="+vt+"&NOM="+nom
 fr.src=to
 fr.style.visibility="visible"
 //alert("to="+to)
}

var shmzsm=0
var maxmzsm=240
var tmzsm=null

function DelPaym(vt,ind,nom)
{
 //alert("DelPaym.vt="+vt)
 var t=GetId("tbpaym")
 if ( t == null || t == undefined ) return
 var tr=GetId("trpaym"+nom)
 if ( tr == null || tr == undefined ) return
 var nrow=tr.rowIndex
 if ( nrow == null ) return

 if ( ClosedOrd() > 0) // --- ORDER CLOSED - > CREATE ONE CANCEL ORDER (-) AND ONE NEW ORDER ( TO NEW PAYMENT )
 {
  var prm="DelPaym"
  var tbl=<m:serverExec expr='W +$$NMB^W4HZMST($$GETP^%W1PRM("HZM"))' varName='PRM' varValue='prm' />
  tbl=Trim(tbl)
  if ( !(tbl>0) )
  {
    MsgI("TABLENUMBERISWRONG")
    return
  }
  var prm="w4payvw.DelPaymC;"+vt+";"+ind+";"+nom
  //alert("prm="+prm) 
  var res=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) N A S A=$$^W4DELPYM(PRM) S:A="" A="ER::DELPAYMENTERROR" W A' varName='PRM' varValue='prm' />
  res=Trim(res)
  //alert("w4payvw.DelPaym.res="+res)
 
  var er=ParseTxt(res,":",1,1)
  var neword=ParseTxt(res,":",2,2)
  var msg=ParseTxt(res,":",3,3)

  if ( ( neword == '' || isNaN(neword) ) && msg=="" )
  { 
    er="ER"
    msg="DELPAYMENTERROR"
  }

  if ( er== "ER" )
  { 
   MsgI(msg)
   return
  }

  if ( +neword>0 )
  {
    var to="w4ordls.jsp?JB="+GetJB()+"&TABLEHIST="+tbl
    parent.location.replace(to)
    return
  }

  return
 } //-------------------- END PAYMENT DELETING FROM NEW ORDER

 // ---------------------- DELETE PAYMENT FROM OPEN ORDER ---
 //alert("vt="+vt)
 var del=true // confirm(Txt4Msg("DELETEPAYMENT"))
 if (del) // --------------------   delete ----------------
  {
    if ( vt == 3 )
    {
     PayCA(nom)
     return
    } 

    prm="w4payvw.DelPaym;"+vt+";"+ind+";"+nom+";w4payvw:DelPaym"
    //alert("DelPaym.prm="+prm)

    MsgI("WAIT","","","","","","",1)

    var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$DELPAYM^W4PAYKB(PRM)' varName='PRM' varValue='prm' />
    a=Trim(a)
    //alert("DelPaym. a="+a)
    
    if ( a == 'MZSM' )
    {
     Wait4Cash()
     return
    }

    if ( a !=="OK" )
    {
       t.rows[nrow].style.backgroundColor=oldbc

       if ( ParseTxt(a,";",1,1) == "ER" )
       { ShowError(vt,nom); return }

       MsgI(a)
       return;
    }

    var hrf=self.location.href
    self.location.replace(hrf)

    if ( parent.bt !== null && parent.bt !== undefined )
    {
     parent.bt.location.replace("w4paybt.jsp?JB="+GetJB())
    }

    return
  }

 t.rows[nrow].style.backgroundColor=oldbc
}

function ShowDelPaymOrders(tbl,ord1,ord2)
{
 var hrf=HrefWithoutFirst(parent)
 PutHrf("HREFLS-S",hrf)
 var prm="w4payvw.ShowDelPaymOrders;"+ord1+","+ord2
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^W4TMPANS("FNDORD","MORD",PRM) W 1' varName='PRM' varValue='prm' />
 var to="w4ordls.jsp?JB="+GetJB()+"&TABLEHIST="+tbl
 parent.location.replace(to)
}

function ShowCmntPage(to)
{
 //alert("ShowCmntPage")
 var fr=document.getElementById("ifrcmnt")
 fr.style.left="20%"
 fr.style.width="60%"
 fr.style.height="80%"
 fr.style.top="10%"
 fr.style.backgroundColor="white"
 fr.src=to
 fr.style.visibility="visible"
} 

function CloseMsg()
{
  document.getElementById("ifrcmnt").style.visibility = "hidden"
  document.getElementById("ifrcmnt").src=""
}

function CrCardInput()
{
 //alert("w4payvw.CrCardInput")
 var prm="w4payvw.CrCardInput"
 var a=<m:serverExec expr='D KILLVAR^W4PAYKB("PAYM"),KILLVAR^W4PAYKB("DOP") D CREATE^W4PAY(3,"CRCARD") W 1' varName='PRM' varValue='prm' />
 //self.location.replace("w4payvw.jsp?JB="+GetJB()+"&VT=3&VZ=CRCARD") // *** 20/03/22
 var to="w4paykb.jsp?JB="+GetJB()+"&VT=3&VZ=CRCARD"
 parent.fn.location.replace(to)
 //alert("CrCardInput.to="+to)
}

function SugAshrai()
{
 var prm='w4payvw.SugAshrai'
 var sum=<m:serverExec expr='W +$$GET^W4TMPPAY(3,"SUM")' varName='PRM' varValue='prm' />
 parent.location.replace("w4paycap.jsp?JB="+GetJB()+"&SUM="+sum)
}

function PayCA(NomDel) // --------- DELETE CREDIT CARD PAYMENT
{
 //alert("PayCA")
 KillPrmEr()

 if ( typeof NomDel == 'undefined' ) { NomDel='' }

 <m:if expr='$$^W4MPCA'>
  MsgI("CHECKMPBONUS")
  Sleep(1)
  var hrf=HrefWithoutFirst(parent)
  PutHrf("HRFMPPAY",hrf)
  var prm="w4payfn.PayCA-MP"
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$^WMPAYC' varName='PRM' varValue='prm' />
  a=Trim(a) 
  var er=ParseTxt(a,"\\",1,1)
  var er1=ParseTxt(a,"\\",2,2)
  if ( !isNaN(er) )
  {
   if ( er < 0 )
   {
     MsgI(er1)
     Sleep(2)
     return 
   } 

   if ( er>0 )
   {
    var msg="<!>["+er+"] "+unescape(er1)
    //alert("msg2="+msg)
    MsgI(msg)
    Sleep(2)
   } 
  }

  var to="wmshow.jsp?JB="+GetJB()+"&PROC=Submit()&ONESW=1"
  self.location.replace(to)
  var to="w3stam.jsp?JB="+GetJB()
  return
 </m:if>

 var to="w4payc.jsp?JB="+GetJB()+"&DEL="+NomDel

 <m:if expr='$$^W4CBFROM'>
  to="w4paycb.jsp?JB="+GetJB()+"&DEL="+NomDel+"&LKH="+Cust()
 </m:if>
 //alert("to="+to)
 CallIfr(to,"cabg","",-10)
 
 var to="w4paycamsg.jsp?JB="+GetJB()+"&DEL="+NomDel
 CallIfr(to,"camsg",self,100)
}

function CibEmv()
{
 var to="w4cibemv.jsp?JB="+GetJB() //+"&DEL="+NomDel
 CallIfr(to,"cibbg","",-10)
}

function PayCib()
{
 setTimeout("CibEmv()",500)
 var to="w4cibemvmsg.jsp?JB="+GetJB() //+"&DEL="+NomDel
 //alert("w4payvw.PayCib.to="+to)
 CallIfr(to,"cibmsg",self,100)
}

function TnbEmv()
{
 var to="w4tnbemv.jsp?JB="+GetJB() //+"&DEL="+NomDel
 CallIfr(to,"tnbbg","",-10)
}

function PayTnb()
{
 setTimeout("TnbEmv()",500)
 var to="w4tnbemvmsg.jsp?JB="+GetJB() //+"&DEL="+NomDel
 //alert("w4payvw.PayTnb.to="+to)
 CallIfr(to,"tnbmsg",self,100)
}

function CashEmv(prmcsh)
{
 if ( typeof prmcsh == "undefined" ) prmcsh=""

 var to="w4cshemv.jsp?JB="+GetJB() //+"&DEL="+NomDel

 var hrf=self.location.href
 hrf=hrf.substring(0,hrf.lastIndexOf("/"))
 hrf=hrf+"/w4cshget.jsp"
 hrf="" // *** 20/04/25

 var hzm=GetPrmOrd()

 var prm="w4payvw.CashEmv"
 var sum=<m:serverExec expr='W +$$GET^W4TMPPAY(9,"SUM")' varName='PRM' varValue='prm' />
 var to="w4cshemv.jsp?JB="+GetJB()+"&HZM="+hzm+"&SUM="+sum+"&BCKURL="+hrf+"&PRMCSH="+prmcsh
 //alert("w4payvw.CashEmv.to="+to)
 //console.log("w4payvw.CashEmv.to="+to)

 CallIfr(to,"cshbg","",-10)
}

function PayKashCash()
{
 setTimeout("CashEmv()",500)
 var to="w4cshemvmsg.jsp?JB="+GetJB() //+"&DEL="+NomDel
 //console.log("w4payvw.PayKashCash.to="+to)
 CallIfr(to,"cshmsg",self,100)
}

function Wait4EnterCshCode(fn,cnc,msg)
{
 if ( typeof fn == "undefined" ) return
 if ( typeof cnc == "undefined" ) cnc=""
 if ( typeof msg == "undefined" ) msg=""

 setTimeout(function() { CashEmv(fn) } ,500)

 var to="w4cshemvmsg.jsp?JB="+GetJB()
 if ( cnc !== "" ) to=to+"&CNC="+cnc
 if ( msg !=="" ) to=to+"&TXT="+msg
 //alert("to="+to)
 CallIfr(to,"cshmsg",self,100)
}

function KillPrmEr()
{
 var prm='w4payvw.KillPrmEr'
 var a=<m:serverExec expr='D KILL^%W1PRM("ER") W 1' varName='PRM' varValue='prm' />
}

function MsgCaClose(prm) // -- End Credit Card processing ( w4camsg.jsp )
{
  if ( typeof prm == 'undefined' ) prm=0
  //alert ( "MsgCaClose: prm="+prm)
  //alert("parent.location="+parent.location.href)

  var prm1="w4payvw.MsgCaClose"
  var cbvz=<m:serverExec expr='W $S(+$$^W4CBFROM=0:0,$$^W4S21=0:1,1:2)' varName='PRM1' varValue='prm1' />
  //alert("cbvz="+cbvz)

  if (cbvz == '1' ) // Receipt & CrCard not pass
   { 
    parent.location.replace("w4lcbcr.jsp?JB="+GetJB()+"&LKH="+Cust()+"&VZOK=0")
    return
   }

  if ( cbvz == '2' ) // Receipt & CrCard pass
   {
    var to="w4lcbcr.jsp?JB="+GetJB()+"&LKH="+Cust()+"&VZOK=1"
    //alert("to="+to)
    parent.location.replace(to)
    return
   }

  GetId("camsg").style.visibility="hidden"
  GetId("cabg").style.visibility="hidden"

  if ( prm == 1 || Ashram() ) // ----- delete
   {
    if ( !Ashram() )
    {
     parent.fn.location.replace("w4paykb.jsp?JB="+GetJB()+"&VT=3&VZ=SHOW&SHOW=1")
    }
    if ( !Ashram() )
    {
     parent.fn.location.replace("w4paykb.jsp?JB="+GetJB()+"&VT=3&VZ=SHOW&SHOW=1")
    }
    if ( Ashram() )
    {
     parent.fn.location.replace("w4payfn.jsp?JB="+GetJB())
    }
    self.location.replace("w4payvw.jsp?JB="+GetJB()+"&VT=3&VZ=SHOW&SHOW=1")
    if ( parent.bt !== null && parent.bt !== undefined )
    {
     parent.bt.location.replace("w4paybt.jsp?JB="+GetJB())
    }
    return;
   }
  //alert("VOZVR")
  var prm1='w4payvw.MsgCaClose'
  var b=<m:serverExec expr='D VOZVR^W4PAYKB W 1' varName='PRM1' varValue='prm1' />

  if ( W6() )
  {
  }

  parent.fn.ShowPage(0)
}

function MsgCibClose(prm) // -- End Cibus Card processing ( w4cibemvmsg.jsp )
{
  if ( typeof prm == 'undefined' ) prm=0
  //alert ( "MsgCibClose: prm="+prm)
  //alert("parent.location="+parent.location.href)

  var prm1="w4payvw.MsgCibClose"

  GetId("cibmsg").style.visibility="hidden"
  GetId("cibbg").style.visibility="hidden"

  if ( prm == 1 ) // ----- delete
  {
     parent.fn.location.replace("w4paykb.jsp?JB="+GetJB()+"&VT=7&VZ=SHOW&SHOW=1")
    self.location.replace("w4payvw.jsp?JB="+GetJB()+"&VT=7&VZ=SHOW&SHOW=1")
    if ( parent.bt !== null && parent.bt !== undefined )
    {
     parent.bt.location.replace("w4paybt.jsp?JB="+GetJB())
    }
    return;
  }

  //alert("VOZVR")
  var prm1='w4payvw.MsgCibClose'
  var b=<m:serverExec expr='D VOZVR^W4PAYKB W 1' varName='PRM1' varValue='prm1' />

  if ( W6() )
  {
  }

  parent.fn.ShowPage(0)
}

function MsgCshClose(prm) // -- End KashCash processing ( w4cshemvmsg.jsp )
{
  if ( typeof prm == 'undefined' ) prm=0
  //alert ( "MsgCibClose: prm="+prm)
  //console.log("parent.location="+parent.location.href+"  prm="+prm)

  var prm1="w4payvw.MsgCshClose"

  GetId("cshmsg").style.visibility="hidden"
  GetId("cshbg").style.visibility="hidden"

  if ( prm == 1 ) // ----- cancel
  {
   var p="w4payvw.MsgCshClose"
   var a=<m:serverExec expr='D RESTQR^W4CSHEMV W 1' varName='P' varValue='p' />
   parent.location.replace("w4pay.jsp?JB="+GetJB()+"&FIRST=1")
   return
  }

  //alert("VOZVR")
  var prm1='w4payvw.MsgCshClose'
  var b=<m:serverExec expr='D VOZVR^W4PAYKB W 1' varName='PRM1' varValue='prm1' />

  if ( W6() )
  {
  }

  parent.fn.ShowPage(0)
}


function MsgTnbClose(prm) // -- End Tenbis Card processing ( w4tnbemvmsg.jsp )
{
  if ( typeof prm == 'undefined' ) prm=0
  //alert ( "MsgTnbClose: prm="+prm)
  //alert("parent.location="+parent.location.href)

  var prm1="w4payvw.MsgTnbClose"

  GetId("tnbmsg").style.visibility="hidden"
  GetId("tnbbg").style.visibility="hidden"

  if ( prm == 1 ) // ----- delete
  {
    parent.fn.location.replace("w4paykb.jsp?JB="+GetJB()+"&VT=10&VZ=SHOW&SHOW=1")
    self.location.replace("w4payvw.jsp?JB="+GetJB()+"&VT=10&VZ=SHOW&SHOW=1")
    if ( parent.bt !== null && parent.bt !== undefined )
    {
     parent.bt.location.replace("w4paybt.jsp?JB="+GetJB())
    }
    return;
  }

  //alert("VOZVR")
  var prm1='w4payvw.MsgTnbClose'
  var b=<m:serverExec expr='D VOZVR^W4PAYKB W 1' varName='PRM1' varValue='prm1' />

  if ( W6() )
  {
  }

  parent.fn.ShowPage(0)
}

function ClosedOrd(ord)
{
 if ( typeof ord == "undefined" ) ord=""

 var prm="w4proc.ClosedOrd;"+ord
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) S:PRM="" PRM=$$GETP^%W1PRM("HZM") S A=$$^W4CLOSE(PRM) S:A="" A=-1 W A' varName='PRM' varValue='prm' />
 a=Trim(a)
 //alert("ClosedOrd.ord="+ord+"  a="+a)
 return a
}

function ClickPartBill(ord,nom)
{
 var prm="w4payvw.ClickPartBill;"+ord+";"+nom
 var partord=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$TV^W4PARTGT(PRM)' varName='PRM' varValue='prm' />
 //alert("partord="+partord)
 var to="w4ordvw.jsp?JB="+GetJB()+"&ORD="+partord+"&PART="+nom+"&FIRST=1"

 var hrf=HrefWithoutFirst(parent)
 //alert("hrf="+hrf)
 PutHrf("HREF-S",hrf)
 parent.location.replace(to)
}

function PaymTotal()
{
  var to="w4payvw.jsp?JB="+GetJB()+"&PYTOT=1"
  self.location.replace(to)
}

function DelPart()
{
 var to="w4chkpsw.jsp?JB="+GetJB()+"&LVL=DELPARTPSW"
 CallIfr(to)
}

var tt 
function ReloadWithoutFast()
{
 //alert("ReloadWithoutFast")
 var hrf=self.location.href 
 hrf=HrefWithoutPrmS(hrf,"&FAST") 
 if ( tt !== null && tt !== undefined )
{
  clearTimeout(tt)
 } 
 self.location.replace(hrf) 
}

function BusyExit(DV)
{
 MsgA("TABLEISBUSY",DV)
 if ( parent && parent.fn && typeof parent.fn.Exit == "function" )
 {
  parent.fn.Exit()
  return
 }

 if ( parent && parent.fn && typeof parent.fn.Back == "function" )
 {
  parent.fn.Back()
  return
 }
}

function OnLoad()
{
 <m:if expr='$$VCSUPER^W4PAYVW'>
  var prm="w4payvw.OnLoad;<m:out expr='$G(%ARG("VT"))' />"
  //alert("prm="+prm)
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$VCSUPBON1^W4PAY(PRM)' varName='PRM' varValue='prm' />
  a=Trim(a)
  if ( a.indexOf("ER;") > -1 )
  {
    var er=ParseTxt(a,";",2,2)
    MsgI(er)
    Sleep(2)
    return
  } 

  var to="w4pay.jsp?JB="+GetJB()+"&ORD="+GetPrmOrd()

  <m:if expr='$L($G(%ARG("VT")))'>
   to=to+"&VT=<m:out expr='%ARG("VT")' />"
  </m:if>

  <m:if expr='$L($G(%ARG("VZ")))'>
   to=to+"&VZ=<m:out expr='%ARG("VZ")' />"
  </m:if>

  //alert("OnLoad.to="+to)

  PutHrf("HRFWVPOP",to)
  var to="w4cardvw.jsp?JB="+GetJB()+"&VP=VCARD&VZ=SHOWBONUS&HD=BONUSVC"
  parent.location.replace(to) 
  return
 </m:if> //---- VCSUPER

 //alert("w4payvw.OnLoad")
 <m:if expr='$G(%ARG("VT"))=6&($G(%ARG("VZ"))="CMNT")'>
  ShowCmntPage("w4cmnhnh.jsp?JB="+GetJB()+"&START=<m:out expr='$G(%ARG("START"))' />");
  return;
 </m:if>

 //alert("SHVA1=<m:out expr='$$SHVA1^W4PAYVW' />")
 <m:if expr='$G(%ARG("VT"))=3&($G(%ARG("VZ"))="SUM")&$$SHVA1^W4PAYVW&($G(%ARG("END"))=1)'>
  CrCardInput()
  return;
 </m:if>

 //alert("PRMC=<m:out expr='$G(%ARG("PRMC"))' />  hrf="+self.location.href)
 <m:if expr='$G(%ARG("VT"))=3&$$^W4AUTHCD($G(%ARG("PRMC")))'>
  MsgI("AUTHNOSHVA","<m:out expr='$P($G(%ARG("TEL")),"^")' /><><m:out expr='$P($G(%ARG("TEL")),"^",2)' />","","","","","","4")
  return;
 </m:if>

 var prm="w4payvw.OnLoad"
 

 <m:if expr='$$BSL^W4PRM'>
  var a=<m:serverExec expr='S A=$$BSLSGINVC^W4PAY S:A?.P A="<PUSTO>" W A' varName='PRM' varValue='prm' />
  a=Trim(a)
  //alert(a)
  if ( a !== "<PUSTO>" )
  {
   MsgI(a)
   var a=<m:serverExec expr='W $$BSLSETSHOW^W4PAY' varName='PRM' varValue='prm' />
  }
 </m:if>

 <m:if expr='$G(%ARG("VT"))=7&($G(%ARG("VZ"))="CIBCARD"!($G(%ARG("VZ"))="CMPCARD"))'>
  var cibemv=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W +$$GETP^%W1PRM("CIBEMV")' varName='PRM' varValue='prm' />
  //alert("cibemv="+cibemv)
  if ( cibemv == '1' ) PayCib()
 </m:if>

 <m:if expr='$G(%ARG("VT"))=9&($$GETP^%W1PRM("NP")=2)'>
  var cshemv=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W +$$GETP^%W1PRM("CSHEMV")' varName='PRM' varValue='prm' />
  //alert("cshemv="+cshemv)
  if ( cshemv == '1' ) PayKashCash()
 </m:if>

 <m:if expr='$G(%ARG("VT"))=10&($G(%ARG("VZ"))="SUM")&($$GETP^%W1PRM("NP")=2)&(+$$GETP^%W1PRM("EMVARM")=0)'>
  var tnbemv=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W +$$GETP^%W1PRM("TNBEMV")' varName='PRM' varValue='prm' />
  //alert("tnbemv="+tnbemv)
  if ( tnbemv == '1' ) PayTnb()
 </m:if>

 if ( parent.bt !== null && parent.bt !== undefined )
  {
   parent.bt.location.replace("w4paybt.jsp?JB="+GetJB())
  }
}

</script>
</head>

<body onLoad="OnLoad()" style="height:<m:out expr='$S($$^W6:100,1:96)' />%">

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrcmnt" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
<iframe name="cwindow" id="camsg" class="ifr"></iframe>
<iframe name="cwindow" id="cabg" class="ifr"></iframe>
<iframe name="cwindow" id="cibmsg" class="ifr"></iframe>
<iframe name="cwindow" id="cibbg" class="ifr"></iframe>
<iframe name="cwindow" id="tnbmsg" class="ifr"></iframe>
<iframe name="cwindow" id="tnbbg" class="ifr"></iframe>
<iframe name="cwindow" id="cshmsg" class="ifr"></iframe>
<iframe name="cwindow" id="cshbg" class="ifr"></iframe>

<m:if expr='($G(%ARG("VT"))=6&($G(%ARG("VZ"))="CMNT"))=0'> <!-- IF NOT  -->
 <m:if expr='($G(%ARG("VT"))=3&($G(%ARG("VZ"))="SUM")&$$SHVA1^W4PAYVW)=0'>
   <m:exec expr='D ^W4PAYVW' />
 </m:if>
</m:if>

</m:session>

</body>
</html>




























































































































































































































































