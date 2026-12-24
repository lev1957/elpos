<html>
<!-- ----------- w4paykb.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W4PAYKB" D ^%W1ARG,^W4CSS' />

<style> 
 overflow-y:auto
</style> 

<script>
<%@ include file="w1procg.jsp" %>
<%@ include file="w4digit.jsp" %>
<%@ include file="w4proc.jsp" %>


function ShowMsg(msg,lf,top,wd,hg)
{
 //alert("msg="+msg)
 if ( typeof lf == 'undefined' ) lf="350"
 <m:if expr='$$1024^W4WDSCR'>
 lf="200"
 </m:if>
 if ( typeof top == 'undefined' ) top="150"
 if ( typeof wd == 'undefined' ) wd="350"
 if ( typeof hg == 'undefined' ) hg="200"

 var fr=parent.vw.document.getElementById("ifrmsg")
 var to="w4msg.jsp?JB="+GetJB()+"&TXT="+msg+"&KIND=1&CLOSE=parent.parent.fn.MainPayReload()"
 fr.src=to

 fr.style.left=lf+"px"
 fr.style.width=wd+"px"
 fr.style.height=hg+"px"
 fr.style.top=top+"px"

 fr.style.backgroundColor="yellow"
 fr.style.visibility="visible"

} 

function PageDown() //---- SIBOT HANAHOT
{
 var prm="w4paykb.PageDown"
 //alert("PD")
 var a=<m:serverExec expr='W $$PGDN^W4MENUBT' varName='PRM' varValue='prm'/>
 //alert("a="+a)
 if (a =="END") 
  {MsgI("LASTPAGE");return }

 parent.vw.location.replace("w4payvw.jsp?JB="+GetJB()+"&VT=6&VZ=CMNT")
}

function PageUp() //------ SIBOT HANAHOT
{
 var prm="w4paykb.PageUp"
 var a=<m:serverExec expr='W $$PGUP^W4MENUBT' varName='PRM' varValue='prm'/>
 //alert("a="+a)

 if (a =="START") 
  {MsgI("FIRSTPAGE");return }

 parent.vw.location.replace("w4payvw.jsp?JB="+GetJB()+"&VT=6&VZ=CMNT")
}

function MainPayReload()
{
 if ( W6() )
 {
   <m:if expr='$$^W4CLOSE($$GETP^%W1PRM("HZM"))' >
    var to="w4hzgmlz.jsp?JB="+GetJB()
    parent.location.replace(to)
    return
   </m:if>
   
   ToKioskOrder()
   return
 }

 var to="w4pay.jsp?JB="+GetJB()+"&ORD=<m:out expr='$$GETP^%W1PRM("HZM")' />"
 //alert("MainPayReload.to="+to)
 parent.location.replace(to)
}

function AckCredit(ord)
{
  setCookie("PSW"+GetJB(),"ACKCREDIT",1)

  Psw("ACKCREDIT")
}

function Back(prm)
{
  //alert("Back.prm="+prm)

  if ( typeof prm== 'undefined' )
   {
     prm=''
   }

  if ( prm == 'TLASEND' )
   {
     TlAs() ;
     return ;
   }

  if ( prm == 'ASEND' )
   {
     As(0) ;
     return ;
   }

  if ( prm == 'HREF' )
   {
     var prm1="w4paykb.Back"
     var hrf=<m:serverExec expr='N A S A=$$GET^%W1PRM("HREF") D KILL^%W1PRM("HREF") S:A="" A="UNDEF" W A' varName='PRM' varValue='prm1' />
     if ( hrf.indexOf("UNDEF") == -1 ) 
     { 
      hrf=unescape(hrf)
      var hrf1=ParseTxt(hrf,"?",2,2)
      //alert("hrf="+hrf+"  hrf1="+hrf1)
      parent.vw.location.replace(hrf)
      self.location.replace("w4paykb.jsp?"+hrf1)
      return ;
     }
   }

  MainPayReload()
  return
}


function As(prm) // -------------- HAKAFA
{
  var prm1="w4paykb.As;"+prm
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D:$G(PRM) ADDSTAGE^W4PAYKB("CUST") D CREATE^W4PAY(4,"SUM") W 1' varName='PRM' varValue='prm1' />
  //alert("As.a="+a)
  parent.vw.location.replace("w4payvw.jsp?JB="+GetJB()+"&VT=4&VZ=SUM")
  self.location.replace("w4paykb.jsp?JB="+GetJB()+"&VT=4&VZ=SUM")
}

function TlAs() // ---------------- TLUSH HAKAFA
{
 var prm="w4paykb.TlAs" 
 var a=<m:serverExec expr='D INITTL^W4PAYKB W 1' varName='PRM' varValue='prm' />
 parent.vw.location.replace("w4payvw.jsp?JB="+GetJB()+"&VT=4&VZ=TL")
 self.location.replace("w4paykb.jsp?JB="+GetJB()+"&VT=4&VZ=TL")
}

function CibHow()
{
  var prm="w4paykb.CibHow"
  var a=<m:serverExec expr='D ADDSTAGE^W4PAYKB("SUM") D PUT^%W1PRM("NP",1) D CREATE^W4PAY(7,"HOW") W 1' varName='PRM' varValue='prm' />
  parent.vw.location.replace("w4payvw.jsp?JB="+GetJB()+"&VT=7&VZ=HOW")
  self.location.replace("w4paykb.jsp?JB="+GetJB()+"&VT=7&VZ=HOW")
}

function CibCard() //-- VZ= CIBCARD OR CMPCARD OR  --> Pay()
{
  var prm="w4paykb.CibCard"
  var vz=<m:serverExec expr='W $$CIBHOW^W4PAYKB' varName='PRM' varValue='prm' />
  //alert("VZ="+vz)
  if ( vz == '0' ) return
 
  parent.vw.location.replace("w4payvw.jsp?JB="+GetJB()+"&VT=7&VZ="+vz)
  self.location.replace("w4paykb.jsp?JB="+GetJB()+"&VT=7&VZ="+vz)
}

function VcAct() // ------- ValueCard Payment --> VVCARD^W4CARDKB --> ^WVPAY
{
  //alert("w4paykb.VcAct")
  var prm="w4paykb.VcAct"
  var vz=<m:serverExec expr='W $$VCACT^W4PAYKB' varName='PRM' varValue='prm' />
  //alert("VZ="+vz)

  PutHrf("HRFWVPOP","w4pay.jsp?JB="+GetJB())

  if ( vz == "SHOWBONUS" )
  {
   parent.location.replace("w4cardvw.jsp?JB="+GetJB()+"&VP=VCARD&VZ="+vz)
   return
  }

  if ( vz == "SHOWHIST" )
  {
   parent.location.replace("w4card.jsp?JB="+GetJB()+"&VP=VCARD&VZ="+vz+"&HD=SHOWHISTVC")
   return
  }

  // tashlum be V/C
  parent.location.replace("w4card.jsp?JB="+GetJB()+"&VP=VCARD&VZ="+vz+"&HD=VCPAYMENT")
}

//var ttold=0

function OnKeyPress(e)
{
 var cd=0
 if ( e.keyCode) { cd= e.keyCode }
 if ( e.which ) { cd = e.which }
 if (!cd) return
 if ( EnterPressed(cd))  { Sbm() ; return }

 var rkv=GetId("rkvid") ;
 if (rkv == null || rkv == undefined ) return ;

 var rkvv = rkv.value
 var bgc=rkv.style.backgroundColor
 //alert("bgc="+bgc)
 if ( bgc.indexOf("white") < 0 )
  { rkv.value = ""
    rkv.style.backgroundColor = "white"
    rkv.style.color = "black"
  }
}

function MsgI(Txt,Prm,Style,wd,hg,left,top,kind)
 {
  var win=parent.parent.vw
  var id="ifrmsg"
  MsgIfr(win,id,Txt,Prm,Style,wd,hg,left,top,kind)
 }


function ShowPage(vt)
{
    //alert("ShowPage : "+vt )

    if (vt)
    {
     var to="w4paykb.jsp?JB="+GetJB()+"&VT="+VT()+"&VZ="+VZ()
     parent.fn.location.replace(to)
     to="w4payvw.jsp?JB="+GetJB()+"&VT="+VT()+"&VZ="+VZ()
     //alert("to="+to)
     parent.vw.location.replace(to)
    }

    if (!vt)
    {
     var prm="w4paykb.ShowPage;"+vt
     var a=<m:serverExec expr='N VT S VT=$$^W4PRMSRV(PRM) D CLEAR^W4PAYKB W 1' varName='PRM' varValue='prm' />
     var to="w4payfn.jsp?JB="+GetJB()
     parent.fn.location.replace(to)
     var to="w4payvw.jsp?JB="+GetJB()
     //alert("to="+to)
     parent.vw.location.replace(to)
    }

    var to="w4paybt.jsp?JB="+GetJB()
    if ( parent.bt !== null && parent.bt !== undefined )
    {
     parent.bt.location.replace(to)
    }
}

var tmzsm
var shmzsm=0
var maxmzsm=240

function Wait4Cash()
{
 var prm="w4paykb.Wait4Cash"

 var waitcash=localStorage.getItem("waitcash")
 if (waitcash == null ) { waitcash=1; localStorage.setItem("waitcash",1) }

 console.log("w4paykb.Wait4Cash.waitcash="+waitcash)

 var a=<m:serverExec expr='W +$$GETP^%W1PRM("MZSM")' varName='PRM' varValue='prm' />
 if ( a=='1' || a == '2' || shmzsm > maxmzsm || waitcash == 0 )
 {
  //console.log("w4paykb.Wait4Cash.Stop Loop") 
  var to="w4pay.jsp?JB="+GetJB()
  if (tmzsm) clearTimeout(tmzsm)
  localStorage.removeItem("waitcash")
  parent.location.replace(to) 
  return
 }

 if ( shmzsm % 2 == 0 && shmzsm>0)
 {
   var tx="!"+(shmzsm/2)
   MsgI(tx,"","","","","","","1.5")
 }

 shmzsm=shmzsm+1
 tmzsm=setTimeout("Wait4Cash()",500)
}

function Pay() // --> PAY2ORD^W4PAYKB
{
  var prm="w4paykb.Pay"
  <m:if expr='$G(%ARG("VT"))=7!($G(%ARG("VT"))=10)' >
    ShowMsg("<m:out expr='$$CNWEB^%L1FRM($$TV^%W1DICT($$^%W1LNG,"WAIT"))' />")
  </m:if>

  var b=<m:serverExec expr='N A S A=$$SPA^%L1FRM($$PAY2ORD^W4PAYKB) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
  b=Trim(b)
   
  var msger="<m:out expr='$$TV^%W1DICT($$^%W1LNG,"DEALSUCCESSFULL")' />"
  //alert("Pay:b="+b+" msger="+msger )

  if ( b !== 'OK' )
  {
   var er=ParseTxt(b,"*",1,1)
   msger=" *** ERROR "+er

   if ( er.indexOf('CIBERR')>-1 ) // --- CIBUS ERROR
   { 
    //alert(1)
    var erc=ParseTxt(b,"*",2,2)
    var res=ParseTxt(b,"*",4,4)
    if ( res.length == 0 ) res=erc
    //alert("res="+res)
    var prm="w4paykb.Pay;"+res
    //alert("prm="+prm)
    msger=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$^WCGM(PRM)' varName='PRM' varValue='prm' />
    //alert("msger="+msger)
   }

   if ( er.indexOf('TBERR')>-1 ) // --- TENBIS ERROR
   { 
    //alert(1)
    var erc=ParseTxt(b,"*",2,2)
    var msger=ParseTxt(b,"*",3,3)
    if ( msger == "" ) { msger=erc }
   }

   if ( er == 'ERR' )
   { 
    var erc=ParseTxt(b,"*",2,2)
    var err1=ParseTxt(b,"*",3,3)
    var err2=ParseTxt(b,"*",4,4)
    //alert("err2="+err2)
    var hbreg=true
    var smb=erc.charCodeAt(0)
    var smb1=erc.charCodeAt(1)
    if ( smb > 64 && smb < 91 && smb1 > 64 && smb1 < 91 ) hbreg=false
    if ( smb > 96 && smb < 123 && smb1 > 96 && smb1 < 123 ) hbreg=false
    if ( hbreg )
    {
     MsgI("!"+erc+" "+err1,err2)
    }
    if ( !hbreg )
    {
     MsgI(erc,err1)
    }
    return
   }

   if ( er == 'ASKTLMN' )
   { 
    var hrf=HrefWithoutFirst(self)
    PutHrf("HRFTL",hrf)
    var to="w4asktlmn.jsp?JB="+GetJB()+"&PRM="+b+"&FIRST=1"
    self.location.replace(to)
    return
   }

   ShowMsg(msger,300,80,400,500)
   return
  }

  //MsgI("PAID")
  //Sleep(1)
  ShowPage(0)
}

function PayTooBig()
{
 MsgA("PAYSUMTOOBIG")
 var topay=GetId("topayid")
 if ( topay !== undefined && topay !== null )
 {
   var prm="w4paykb.Sbm"
   var vl=<m:serverExec expr='N HZM S HZM=$$GETP^%W1PRM("HZM") W $$ITRA^W4HZMST(+HZM)' varName='PRM' varValue='prm' />
   topay.value=vl
   SetRkvFocus(topay)
   return true
 }
 return false

}

function RestoreValue(rkvl0,topayvl0)
{
   var toel=GetId("topayid")
   var toelvl=topayvl0
   if ( toel == null || toel == undefined )
   { toel=GetId("rkvid") ; toelvl= rkvl0 }
   if ( toel !== null && toel !== undefined )
   {
    toel.value=toelvl
    toel.focus()
   } 
}

function Sbm() // ---> SbmOk
{
  //console.log("w4paykb.Sbm")
  var rkv=GetId("rkvid")
  if (rkv == null || rkv == undefined ) return ;
  var rkvl=rkv.value

  var prm="w4paykb.Sbm-TZ"
  var a=<m:serverExec expr='W +$$GETP^%W1PRM("HEADTZ")' varName='PRM' varValue='prm' />
  a=Trim(a)

  if ( a == '1' )
  {
   prm="w4paykb.Sbm-TZ1;"+rkvl
   var errtz=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$^W4TZ(PRM)' varName='PRM' varValue='prm' />
   errtz=Trim(errtz)
   if ( errtz == '0' || rkvl == "" ) 
   {
    MsgA("TZWRONG")
    GetId("rkvid").focus()
    return
   }

   var prm="w4paykb.Sbm-2;"+rkvl
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$PUTOPRTZ^W4PAYFN(PRM)' varName='PRM' varValue='prm' />
   var hrf=parent.location.href
   parent.location.replace(hrf)
   return
  }
  
  if ( window["rkvl"] !== undefined )
  {
    rkvl = window["rkvl"]
    delete window["rkvl"]
  }

  var rkvl0=rkvl
  //alert("Sbm.rkvl="+rkvl)
  var topay=GetId("topayid")
  var topayvl=GetVl("topayid")

  var topayvl0=topayvl
  
  var a,paid

  var focid=getCookie("RKVID"+GetJB())
  if ( focid !== null && focid !== undefined )
  { 
   if ( focid == 'topayid' ) { SetRkvFocus(rkv); return }
  }

  <m:if expr='$G(%ARG("VT"))=11&($G(%ARG("VZ"))="RCPNMB")' >
   if ( rkvl == "" )
   {
    var to="w4tlmlst.jsp?JB="+GetJB()+"&FIRST=1"
    CallIfr(to,"ifr",parent.vw,10,"90%","80%","5%","10%")
    return
   } 
  </m:if>

  //alert("VZ=<m:out expr='$G(%ARG("VZ"))' />")

  <m:if expr='$G(%ARG("VZ"))="SUM"!($G(%ARG("VZ"))="PAYM")' >
    var prdiv=false 
    var znam=1

    if ( rkvl.indexOf("/") > -1 )
     {
       prdiv=true
       znam=ParseTxt( rkvl,"/",2,2)
       if ( isNaN(znam) )
       {
         MsgI("AFTERSLASHPAYMENTSNUMBERONLY")
         RestoreValue(rkvl0,topayvl0)
         return
       }

       if ( +znam == 0 )
       {
         MsgI("DIVIDE TO ZERO !")
         RestoreValue(rkvl0,topayvl0)
         return
       }
       paid=ParseTxt( rkvl,"/",1,1)
       var prm="w4paykb.Sbm;"+paid
       setCookie("w4paykbSbmPrm"+GetJB(),prm,1)
       var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SUMTOOBIG^W4PAYKB(PRM)' varName='PRM' varValue='prm' />
       a=Trim(a)
       //alert("Sbm.a="+a)
       if ( a == "1" )
       {
         if ( PayTooBig() ) return
          return // - 19/08/18
       }

       <m:if expr='($G(%ARG("VT"))=3)&($$ITRA^W4HZMST(+$$GETP^%W1PRM("HZM"))>0)' >
        paid=Calc(paid) 
        var to="w4paym.jsp?JB="+GetJB()+"&TOPAY="+topayvl+"&RCVD="+paid+"&COLPAY="+znam

        <m:if expr='$$EMV^W4PRM=1'>
        if ( +GetVl("arm") !== 1 )
        {
          to=to+"&EMV=1"
        }
        </m:if>

        <m:if expr='$$EMV^W4PRM=3'>
        if ( +GetVl("arm") !== 1 )
        {
          to=to+"&EMV=3"
        }
        </m:if>

        <m:if expr='$$EMV^W4PRM=4'>
        if ( +GetVl("arm") !== 1 )
        {
          to=to+"&EMV=4"
        }
        </m:if>

        var toback="w4pay.jsp?JB="+GetJB()+"&FIRST=1"
        PutHrf("HRFPY",toback)
        parent.location.replace(to)
        return
       </m:if>

       <m:if expr='($G(%ARG("VT"))=10)&($$ITRA^W4HZMST(+$$GETP^%W1PRM("HZM"))>0)' >
        paid=Calc(paid) 
        var to="w4paytb.jsp?JB="+GetJB()+"&TOPAY="+topayvl+"&RCVD="+paid+"&COLPAY="+znam
        var toback="w4pay.jsp?JB="+GetJB()+"&FIRST=1"
        PutHrf("HRFPY",toback)
        parent.location.replace(to)
        return
       </m:if>

       if ( topayvl.indexOf("/") == -1 && znam > 1 )
       {
        var toel=GetId("topayid")
        if ( toel == null || toel == undefined ) toel=GetId("rkvid")
        if ( toel == null || toel == undefined )
        {
         toel.value = Math.round(topayvl/znam)
         topayvl=toel.value
        }
       }
     } 

    if ( topayvl.indexOf("/") > -1 ) prdiv=true

    if ( !prdiv )
    {
      var prdiv1=getCookie("DIV"+GetJB())
      if ( prdiv1 !==null && prdiv !== undefined )
      { 
        if ( prdiv1 == '1' ) prdiv=true
        setCookie("DIV"+GetJB(),"",0)
      }
    }

    if ( topay !== null && topay !== undefined )
    {
     topayvl=CalcVl(topay)
     if ( topay == "!" ) return
    }

    rkvl=CalcVl(rkv)+""

    if ( rkvl == "!" ) return

    if ( prdiv)
    {
     <m:if expr='$G(%ARG("VT"))>2&(($G(%ARG("VT"))=6)=0)' >
      var prm1="w4paykb.Sbm;"+topayvl+";"+rkvl+";<m:out expr='$G(%ARG("VT"))' />"
      //alert("prm1="+prm1)
      a=<m:serverExec expr='S PRM1=$$^W4PRMSRV(PRM1) D PUT^%W1PRM("DIV",PRM1) W 1' varName='PRM1' varValue='prm1' />
     </m:if>
    }
  </m:if>
 
  var hd=self.location.href
  var prm="w4paykb.Sbm;"+rkvl+";"+topayvl
  //alert("Sbm.prm="+prm)

  setCookie("w4paykbSbmPrm"+GetJB(),prm,1)
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SBM^W4PAYKB(PRM)' varName='PRM' varValue='prm' />
  a=Trim(a)
  //alert("w4paykb.Sbm.a="+a)

  var ok=ParseTxt(a,";",1,1)
  var msg=ParseTxt(a,";",2,2) 
  
  var prm=ParseTxt(a,";",3,3)

  if (msg=='' && ok =='0' ) { msg='DATAINVALID' }

  if ( msg == "PAYSUMTOOBIG" )
  {
     if ( PayTooBig() ) return
     return // - 19/08/18
  }

  if ( msg == 'TIP' )
   {
     ShowTip(prm ) ;
     return; 
   }

  if ( msg == 'FINDCUST' )
   {
    FindCust("rkvid","rkvid",1,5,"","92%",380,100)
    return
   }

  if ( msg == 'FINDCMP' )
   {
    FindCust("rkvid","rkvid^WCCMP",1,5,"","92%",380,100)
    return
   }

  if ( msg == 'PSW' )
  {
   noIfrHide=0;
   var fr=document.getElementById("ifr")
   var lvl=2
   if ( prm !=="" ) lvl=prm // --- 28/04/22
   var to="w4chkpsw.jsp?JB="+GetJB()+"&LVL="+lvl+"&HEAD="+prm
   if ( TabletValue() == "1" ) to=to+"&WIDTH=70"
   //alert("src="+fr.src)
   fr.style.left="5px"
   fr.style.width="90%"
   fr.style.height="90%"
   if ( TabletValue() == '1' ) fr.style.height="96%"
   fr.style.top="0px"
   fr.src=to

   fr.style.backgroundColor="white"
   fr.style.visibility="visible"
   return
  }

  //alert("msg="+msg+"  ok="+ok+"  prm="+prm)
  if (ok == '0' )
   {
    MsgIfr(parent.vw,"ifrmsg",msg,prm,"","","","",270)
    rkv.value="";

    <m:if expr='$G(%ARG("VZ"))="SUM"' >
     var prm="w4paykb.Sbm;<m:out expr='$G(%ARG("VT"))' />;<m:out expr='$G(%ARG("VZ"))' />"
     var vl=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$VLDFLT^W4PAYKB(PRM)' varName='PRM' varValue='prm' />
     rkv.value=vl
    </m:if>

     rkv.style.backgroundColor="darkblue"
     rkv.style.color="white"
     return
   }

   SbmOk(a)
 }


function ClickMenu(rkvl,cd)
{
  //alert("w4paykb.ClickMenu.rkvl="+rkvl+" cd="+cd)
  var prm="w4paykb.ClickMenu;"+rkvl
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SBM^W4PAYKB(PRM)' varName='PRM' varValue='prm' />
  a=Trim(a)

  //alert("a="+a)
  if ( a == "PAYSUMTOOBIG" )
  {
    if ( PayTooBig() ) return
    return // -- 19/08/18
  }

  SbmOk(a)
}


function SbmOk(a,notip)
 {
  //alert("w4paykb.SbmOk: a="+a+" ; VT="+VT()+"  VZ="+VZ()+" END=<m:out expr='$G(%ARG("END"))' />")
  
  if ( typeof notip == 'undefined' ) notip=""

  if (a == '1') 
   {
    ShowPage(1)
    return
   }

  if (a == 'END') 
   {
    <m:if expr='$G(%ARG("VT"))=3' > // -------- CREDIT CARD

     <m:if expr='$G(%ARG("VZ"))="SUM"&($G(%ARG("END"))<1)' >
      var prm="w4paykb31"
      var s=<m:serverExec expr='D ADDSTAGE^W4PAYKB("SUM") W 1' varName='PRM' varValue='prm' />
      var to="w4payvw.jsp?JB="+GetJB()+"&VT=3&VZ=SUM&END=1"
      parent.vw.location.replace(to)
      <m:if expr='$G(@$$^W4PRM@("SHVA1"))=0'>
       self.location.replace("w4paykb.jsp?JB="+GetJB()+"&SHOW=0")
      </m:if>
      return

    </m:if>

     <m:if expr='$G(%ARG("VZ"))="PAYM"' >
      //alert("PAYM")
      var prm="w4paykb32"
      var a=<m:serverExec expr='D ADDSTAGE^W4PAYKB("PAYM") D CREATE^W4PAY(3,"CRCARD") W 1' varName='PRM' varValue='prm' />
      parent.vw.location.replace("w4payvw.jsp?JB="+GetJB()+"&VT=3&VZ=CRCARD")
      self.location.replace("w4paykb.jsp?JB="+GetJB()+"&VT=3&VZ=CRCARD")
      return
     </m:if>

     <m:if expr='$G(%ARG("VZ"))="CRCARD"!($G(%ARG("VZ"))="DOP")' >

      <m:if expr='$G(%ARG("VZ"))="CRCARD"' >
       var prm="w4paykb33"
       var a=<m:serverExec expr='D ADDSTAGE^W4PAYKB("CRCARD") W 1' varName='PRM' varValue='prm' />
      </m:if>

      var prm="w4paykb35"
      var to="w4payvw.jsp?JB="+GetJB()+"&VT="+VT()+"&VZ="+VZ()+"&END=1"
      parent.vw.location.replace(to)
      self.location.replace("w4paykb.jsp?JB="+GetJB()+"&VT=3&SHOW=0.5")
      return

     </m:if>

    </m:if> //-- END CRCARD

    <m:if expr='$G(%ARG("VT"))=4' > // ---- CREDIT

     <m:if expr='$G(%ARG("VZ"))="CUST"' >
       As(1)
       return
     </m:if>

     <m:if expr='$G(%ARG("VZ"))="SUM"' >
       <m:if expr='$$TLUSH^W4L($$GET^W4TMPPAY(4,"LKHN"))' >
         TlAs() 
         return
       </m:if>

       parent.vw.location.replace("w4payvw.jsp?JB="+GetJB()+"&VT=4&VZ=SUM")
       self.location.replace("w4paykb.jsp?JB="+GetJB()+"&SHOW=ASEND")
       return

     </m:if>

     <m:if expr='$G(%ARG("VZ"))="TL"' >
       parent.vw.location.replace("w4payvw.jsp?JB="+GetJB()+"&VT=4&VZ=TL")
       self.location.replace("w4paykb.jsp?JB="+GetJB()+"&SHOW=TLASEND")
       return
     </m:if>

    </m:if> // -- END CREDIT

    <m:if expr='$G(%ARG("VT"))=6' >
       // -- HANAHOT 
       parent.vw.location.replace("w4payvw.jsp?JB="+GetJB()+"&VT=6&VZ=CMNT&START=1")
       self.location.replace("w4paykb.jsp?JB="+GetJB()+"&VT=6&VZ=CMNT")
       return
    </m:if>

    <m:if expr='$G(%ARG("VT"))=7' >
       // -- CIBUS
      <m:if expr='$G(%ARG("VZ"))="SUM"' >
       CibHow()
       return
      </m:if>

      <m:if expr='$G(%ARG("VZ"))="HOW"' >
       CibCard()
       return
      </m:if>
    </m:if>

    <m:if expr='$G(%ARG("VT"))=8' >
       // -- VCARD
      <m:if expr='$G(%ARG("VZ"))="HOW"' >
       VcAct() // --> w4card --> w4cardkb --> VVCARD^W4CARDKB --> WVPAY
       return
      </m:if>

    </m:if>

    <m:if expr='$G(%ARG("VT"))=14' > // BSL POINTS
       var to=HrefWithoutFirst(self)
       to=HrefWithoutPrmS(to,"&SHOW")
       to=to+"&SHOW=0"
       //alert("to="+to) 
       self.location.replace(to)
       to="w4payvw.jsp?JB="+GetJB()+"&VT=14&VZ=RES"
       parent.vw.location.replace(to)
       return
    </m:if>

    if ( TipCash() )
    {
     var prm="w4paykb.SbmOk-tip"
     var b=<m:serverExec expr=' D PUTTIP^W4PAYKB W 1' varName='PRM' varValue='prm' />
     //alert("TipCash")
    }

    Pay()
    return
   }   // ------ 'END'

   if ( a.substr(0,8)== "END^MZM^" )
   {
     var ord=ParseTxt(a,"^",3,3)
     var cash=ParseTxt(a,"^",4,4)
     ord=ord+"~"+GetJB()
     var req,psw=""
     if ( cash<0 ) { req="withdraw" ; cash=-cash ; psw="<m:out expr='$G(@$$^W4PRM@("CODEMZSM"),1111)' />" }
     else ( req="payment")

     <m:if expr='$$YAAT^W4DEFPRN'>
       psw=""
     </m:if>

     var sid='<m:out expr='$G(@$$^W4PRM@("MZSM","SID"))' />'
     var to='<m:out expr='$G(@$$^W4PRM@("MZSM","URL"))' />'
     if ( to=="" ) to="https://posapi.damkasys.co.il/api/v1/coc/payment"

     to=to+"?orderId="+ord
     to=to+"&amount="+cash+"&secretKey="+sid
     to=to+"&request="+req
     if ( psw !== "" ) to=to+"&code="+psw
     //alert("to="+to)
     var prm="w4paykb.SbmOk"
     var a=<m:serverExec expr='D KILL^%W1PRM("MZSM") W 1' varName='PRM' varValue='prm' />
     //CallIfr(to,"ifr",self,10,"1%","1%","1%","1%",'1')
     CloseDivCash()

     setTimeout("SendMzSmCmd('"+to+"')",100)
   } 
}

function SendMzSmCmd(to)
{
  if (FetchIfr(to)) { Wait4Cash() ; return }
  
  var to="w4pay.jsp?JB="+GetJB()
  parent.location.replace(to) 
}

function CloseDivCash()
{
  var divcash=GetId("kbid")
  if (divcash) {
   //divcash.style.display="none"
   divcash.innerHTML='<m:out expr='$$MZSMWAIT^W4PAYKB' />'
  } 
}

function ShowTip(prmtip)
{
 <m:if expr='$G(@$$^W4PRM@("TIPMZERO"))' >
 if ( VT() == '1' ) prmtip=0
 </m:if>

  var to="w4paykb.jsp?JB="+GetJB()+"&VT="+VT()+"&VZ="+VZ()+"&SHOW=TIP&TIP="+prmtip
  //alert("ShowTip: to="+to)
  self.location.replace(to)
}

function Psw(lvl)
{
 var wd,hg
 wd=InnerWidth(self)
 hg=InnerHeight(self)

 if ( typeof lvl == 'undefined') lvl=2 

 noIfrHide=0;
 var fr=document.getElementById("ifr")
 var to="w4chkpsw.jsp?JB="+GetJB()+"&LVL="+lvl
 fr.src=to
 //alert("src="+fr.src)
 fr.style.left="3%"
 fr.style.width="92%"
 fr.style.height="80%"
 fr.style.top="10%"
 fr.style.visibility="visible"

 if ( TabletValue() == '1' )
 {
  fr.style.left="15%"
  fr.style.width="94%"
  fr.style.height="96%"
  fr.style.top="2%"
 }

}

function ContTip()
{
 var prm="w4paykb.ContTip;"+VT()+";"+VZ() 
 //alert("ContTip: prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D:+PRM=1 SETTIP^W4PAYKB W 1' varName='PRM' varValue='prm' />
 //alert("w4paykb.ContTip2: a="+a+"  VT="+VT()+"  VZ="+VZ())

 var a1=getCookie("w4paykbSbmPrm"+GetJB())
 setCookie("w4paykbSbmPrm"+GetJB(),"",0)
 if ( a1 !== null && a1 !== undefined )
 {
   Hiyuv(a1)
   return
 } 

 SbmOk(a)
} 

function BackTip()
{
  var prm="w4paykb.BackTip" 
  var a=<m:serverExec expr='D PUT^%W1PRM("NP",1) W 1' varName='PRM' varValue='prm' />
  self.location.replace("w4paykb.jsp?JB="+GetJB()+"&VT="+VT()+"&VZ="+VZ())
}

function TipCash()
{
 var prm="w4paykb.TipCash"
 var a=<m:serverExec expr='W $$TIPCASH^W4PAYKB' varName='PRM' varValue='prm' />
 a=Trim(a)
 if ( a=='1') return true
 return false
}

function Hiyuv(prm)
{
  //alert("Hiyuv")
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM),%ARG("WASTIP")=1 W $$SBM^W4PAYKB(PRM)' varName='PRM' varValue='prm' />
  a=Trim(a)

  var ok=ParseTxt(a,";",1,1)
  var msg=ParseTxt(a,";",2,2) 
  
  var prm=ParseTxt(a,";",3,3)

  if (msg=='' && ok =='0' ) { msg='DATAINVALID' }

  if (ok == '0' )
   {
    MsgIfr(parent.vw,"ifrmsg",msg,prm,"","","","",270)
    rkv.value="";

    <m:if expr='$G(%ARG("VZ"))="SUM"' >
     var prm="w4paykb.Sbm;<m:out expr='$G(%ARG("VT"))' />;<m:out expr='$G(%ARG("VZ"))' />"
     var vl=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$VLDFLT^W4PAYKB(PRM)' varName='PRM' varValue='prm' />
     rkv.value=vl
    </m:if>

     rkv.style.backgroundColor="darkblue"
     rkv.style.color="white"
     return
   }

   SbmOk(a)
 }


function PswOk(lv)
{
 //alert("w4paykb.PswOk.lv="+lv)
 if ( lv == '2' ) // --- 12/04/2022
 {
   SbmOk('END')
   return
 }

 if ( lv == 'PSWLKH' )
 {
   SbmOk('1')
   return
 }

 if ( lv == 'PSWCOUP' )
 {
   var prm="w4paykb.PswOk"
   var a=<m:serverExec expr='D PUT^%W1PRM("NP",2) W 1' varName='PRM' varValue='prm' />
   SbmOk('1')
   return
 }

 if ( lv == "ACKCREDIT" )
 {
  var hrf=self.location.href
  PutHrf("HRFVW-S",hrf)
  var ord='<m:out expr='$$GETP^%W1PRM("HZM")' />'
  var tempcred='0' 

  <m:if expr='$$TEMPCRED^W4PRM'>
   tempcred='1'
  </m:if>

  setCookie("TEMPCRED"+GetJB(),"",0)

  CreditAck(ord,tempcred)
  return
 }

 if ( lv == "PSWARM" ) 
 {
  ChangeArm1()
  return
 }

 ContTip()
}

function PswCnc(lv)
{
 BackTip()
}

function Cnc()
{
 if ( window["rkvl"] !== undefined ) delete window["rkvl"]

  var prm="w4paykb.Cnc; "
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$CNC^W4PAYKB(PRM)' varName='PRM' varValue='prm' />
  //alert("Cnc: a="+a)

  if ( W6() )
  {
    ToKioskOrder()
    return
  }

  if (a == '1') 
   {
     ShowPage(1) 
   }

  if (a == 'BEG') 
   {
    var prm="w4paykb.Cnc2"
    var laststage=<m:serverExec expr='N A S A=$$LASTSTAGE^W4PAYKB S:A?.P A="NOK" W A' varName='PRM' varValue='prm' />
    //alert("laststage="+laststage)

    if ( Ashram() && laststage == 'NOK' )
    {
      ExitAshram()
      return
    }
    //alert("laststage="+laststage)
    if ( laststage !== 'NOK' )
    {
      prm="w4paykb.Cnc3;"+laststage
      var s=<m:serverExec expr='N STG S STG=$$^W4PRMSRV(PRM) D KILLSTAGE^W4PAYKB D PUT^%W1PRM("NP",1) D PUT^%W1PRM("ER","") W 1' varName='PRM' varValue='prm' />
      var to="w4paykb.jsp?JB="+GetJB()+"&VT="+VT()+"&VZ="+laststage
      //alert("to="+to)
      parent.fn.location.replace(to)
      var to="w4payvw.jsp?JB="+GetJB()+"&VT="+VT()+"&VZ="+laststage
      parent.vw.location.replace(to)
      return 
    }

    var hrfp=parent.location.href
    if ( hrfp.indexOf("\&CB=1") > -1 )
     {
      var hrf="<m:out expr='$$GET^%W1PRM("HREF")' />"
      hrf=unescape(hrf)
      //alert("w4paykb.Cnc: hrf="+hrf)
      if ( hrf.indexOf('UNDEF') == -1 )
       {
        var prm='w4paykb.Cnc'
        var a=<m:serverExec expr='D KILL^%W1PRM("HREF") W 1' varName='PRM' varValue='prm' />
        parent.location.replace(hrf)
        return;
       }
     }

    setCookie("FASTCIB"+GetJB(),"",0)
    ShowPage(0)
   }
 
}

function VT()
{
 var vt='<m:out expr='$G(%ARG("VT"))' />'
 return vt
}

function VZ()
{
 var vz='<m:out expr='$G(%ARG("VZ"))' />'
 return vz
}

function LabelImage(imgsrc,sz)
{
 var image='<img src="'+imgsrc+'" style="width:'+sz+'px;height:'+sz+'px" />'
 return image
}

function ChangeArm(sz)
{
 <m:if expr='$$PSWARM^W4PRM'>
  setCookie("PSW"+GetJB(),"PSWARM",1)
  Psw("PSWARM")
  return
 </m:if>
 ChangeArm1(sz)
}

function ChangeArm1(sz)
{
 var arm=GetVl("arm")
 if ( typeof sz == 'undefined' ) sz=40
 //alert("ChangeArm.arm="+arm)
 var prm="w4paykb.ChangeArm;"+arm 
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("EMVARM",PRM) W 1' varName='PRM' varValue='prm' />
 if ( +arm == 1 )
 {
  GetId("lbarm").innerHTML=LabelImage("w4chkboxc.png",sz)
 } 
 else
 {
  GetId("lbarm").innerHTML=LabelImage("w4chkboxn.png",sz)
 } 
}

function ChangeCaPc(sz)
{
 var capc=GetVl("capc")
 if ( typeof sz == 'undefined' ) sz=40
 var prm="w4paykb.ChangeCaPc;"+capc 
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("NOCAPC",1-PRM) W 1' varName='PRM' varValue='prm' />

 if ( +capc  == 1 )
 {
  GetId("lbcapc").innerHTML=LabelImage("w4chkboxc.png",sz)
 } 
 else
 {
  GetId("lbcapc").innerHTML=LabelImage("w4chkboxn.png",sz)
}
}


function OnLoad()
{
 //console.log("w4paykb.OnLoad.hrf="+self.location.href)

 <m:if expr='$G(%ARG("VT"))=7&($G(%ARG("VZ"))="SUM")&$G(%ARG("FAST"))'>
     <m:if expr='$$CIBCMP^W4PRM'>
      var to="w4paykb.jsp?JB="+GetJB()+"&VT=7&VZ=CMPCARD&CREATE=1"
      //alert("w4paykb.OnLoad.to="+to)
      self.location.replace(to)
      return
     </m:if>

     <m:if expr='$$CIBCMPUS^W4PRM'>
      var prm="w4paykb.OnLoad"
      var a=<m:serverExec expr='W $$SETCIBCMP^W4PAYKB' varName='PRM' varValue='prm' />
      a=Trim(a)
      if ( a=="1")
      {
       var to="w4paykb.jsp?JB="+GetJB()+"&VT=7&VZ=CMPCARD&CREATE=1"
       //alert("w4paykb.OnLoad.to="+to)
       self.location.replace(to)
       return
      } 
     </m:if>

     Sbm()
     return
 </m:if>

 <m:if expr='$G(%ARG("VT"))=10&($G(%ARG("VZ"))="SUM")'>
  var a=getCookie("FASTTB"+GetJB())
  setCookie("FASTTB"+GetJB(),"",0)
  if ( a !==null && a !== undefined )
  { 
   if ( +a == 1 )
   {
     Sbm()
     return
   }
  }
 </m:if>

 <m:if expr='$G(%ARG("VT"))=7&($G(%ARG("VZ"))="HOW")'>
  var a=getCookie("FASTCIB"+GetJB())
  //alert("w4paykb.fastcib.a="+a)
  setCookie("FASTCIB"+GetJB(),"",0)
  if ( a !==null && a !== undefined )
  { 
   if ( +a == 1 )
   {
     ClickMenu("1","CIBUSCARD")
     return
   }
  }
 </m:if>

 //alert("emvarm=<m:out expr='$$EMVARM^W4PAYKB' />")
 <m:if expr='$G(%ARG("VT"))=3&(+$$EMVARM^W4PAYKB=0)'>
  <m:if expr='$$SBMCRCARD^W4PAYKB'>
   Sbm()
   return
  </m:if>

</m:if>

 var rkv=GetId("rkvid")
 if (rkv == null || rkv == undefined ) return ;
 setCookie("RKVID"+GetJB(),"rkvid",1)

 <m:if expr='$$NO^W4TBLET1'>
 rkv.focus()
 </m:if>
 //setTimeout("rkv.focus()",100)
} 
</script>

</head>

<body onLoad='OnLoad()' onKeyPress="OnKeyPress(event)" style="height:100%;overflow:hidden">

<div style="height:99%;width:99%" onMouseDown="ifrHide('MUST')" >
<m:if expr='$G(%ARG("VT"))=11&($G(%ARG("VZ"))="RCPNMB")' >
 <m:exec expr='S %ARG("FOOT")="PRESSENTER4TLMLST"' />
</m:if>

<m:exec expr='D ^W4PAYKB' />
</div>
<iframe name="cwindow" id="ifr" class="ifr"></iframe>

</m:session>
</body>
</html>


