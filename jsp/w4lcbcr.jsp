<html>
<!-- -------------------- w4lcbcr.jsp ---------------- -->
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S W3CSS("NOBODY")=1 D ^%W1ARG,^W3CSS I $G(%ARG("FIRST")) D INIT^W4LCBCR' />

<style>
 input { text-align:right }
</style>

<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="w4procl.jsp" %>
<%@ include file="w4mail.jsp" %>

<m:exec expr='D FORMAT^%W1JS,PARSE^%W1JS' />

var noIfrHide=0;

function ChangeColst()
{

 var colst=GetVl("colst")
 if ( colst < MaxSt() )
 {
  MsgA("LINESNUMBERTOOSMALL")
  GetId("colst").value=MaxSt()
  return
 }

 SaveTmp('0')
 hrf=HrefWithoutFirst(self) 
 hrf=HrefWithoutPrmS(hrf,"&COLST")
 hrf=hrf+"&COLST="+colst
 self.location.replace(hrf)
}

function OnKeyPress(e)
{
 var cd=0
 if ( e.keyCode) { cd= e.keyCode }
 if ( e.which ) { cd = e.which }
 //alert("cd="+cd)
 if (!cd) return
 /*
 if ( cd == 113 )
 { FocSelID("cash") ; Delay(); return }
 if ( cd == 114 )
 { PayCrCard() ; Delay(); return }
 */
}

function ChangeCheckCheck()
{
 var prm="w4lcbcr.ChangeCheckCheck;"+GetVl("chkdet")
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("CHKDET",PRM) W 1' varName='PRM' varValue='prm' />
}

function ChangeCheckTz()
{
 var prm="w4lcbcr.ChangeCheckTz;"+GetVl("chktz")
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("CHKTZ",PRM) W 1' varName='PRM' varValue='prm' />
}

function HMK()
{
 <m:if expr='$$GET^%W1PRM("VD")["HMK"' >
  return true
 </m:if>

 return false
}

function SetTz(i)
{
 var tz=GetId("tz"+i)
 var tzvl=GetVl("tz"+i)
 var sum=GetVl("sum"+i)
 if ( +sum>0 && tzvl == "" )
 { tz.value="<m:out expr='$$TZ^W4L($G(%ARG("LKH")))' />" } 
}

function ChangeSum(nom)
{
   var sumch=SumCh()
   //alert("sumch="+sumch+  " cash="+Cash()+"  NikMas="+NikMas()+"  Vz="+Vz() ) 
   var tot=sumch+(+Cash())+(+NikMas()+(+Vz()))
   var itra=ToPay()-tot
  
   if ( GetId("sumch") !== null && GetId("sumch") !== undefined )
   {
    GetId("sumch").innerHTML=Format(sumch,2)
   }
   //alert("tot="+tot)
   GetId("total").innerHTML=Format(tot,2)

   var idpaid=GetId("idpaid")
   if ( idpaid !== null && idpaid !== undefined )
   {
    idpaid.innerHTML=Format(tot,2)
   }

   var iditra=GetId("iditra")
   var idodef=GetId("idodef")
   var iditra1=GetId("iditra1")
   var idodef1=GetId("idodef1")

   if ( itra > 0 || +itra == 0 || !(HMK()) )
   {
    if ( iditra !== null && iditra !== undefined )
    {
     iditra.innerHTML=Format(itra,2)
    }

    if ( iditra1 !== null && iditra1 !== undefined )
    {
     iditra1.innerHTML=Format(itra,2)
    }

    if ( idodef1 !== null && idodef1 !== undefined )
    {
     idodef1.innerHTML="&nbsp;"
    }

    if ( idodef !== null && idodef !== undefined )
    {
     idodef.innerHTML="&nbsp;"
    }
   }

   if ( itra < 0 && HMK() )
   {
     if ( idodef !== null && idodef !== undefined )
     {
      idodef.innerHTML=Format(-itra,2)
     }

     if ( iditra !== null && iditra !== undefined )
     {
      iditra.innerHTML=Format(0,2)
     }

     if ( iditra1 !== null && iditra1 !== undefined )
     {
      iditra1.innerHTML="&nbsp;"
     }

     if ( idodef1 !== null && idodef1 !== undefined )
     {
      idodef1.innerHTML=Format(-itra,2)
     }

   }
}

function ChangeValue(el)
{
 el.value=Format(el.value,2)
}

function SvSt(i)
{
  var sum=GetVl("sum"+i)
  if ( +i>1 && sum == "" ) SaveTmp('0')

  <m:if expr='$$NOMHB^W4CUST' >
   var topay=GetNumHTML("topay")
   var itra=topay-GetNumHTML("total")
   if ( sum == "" && +itra > 0 )
   { 
    GetId("sum"+i).value=itra
    ChangeSum(0) 
   }
  </m:if>

}

function MaxSt()
{
  var tbl=GetId("TblRcpBd")
  var maxst=0
  for (i=tbl.rows.length-1 ; i>0 ; i-- )
  {
   if ( +GetVl("sum"+i) !== 0 ) { maxst=i ; break } 
  }
  return maxst
}

function SaveTmp(chkzero)
{
  var tbl=GetId("TblRcpBd")
  var prm="w4lcbcr.SaveTmp;"+Cust()
  prm=prm+";"+Cash()
  prm=prm+";"+NikMas()
  prm=prm+";"+U2L(ClWeb(Comment()))
  prm=prm+";"+chkzero+";"+GetVl("chkdet")+";"+GetVl("chkprv")+";"
  
  var prm1=""
  var maxst=MaxSt()

  for ( i=1 ; i < maxst+1; i++)
  {
   prm1=GetVl("sum"+i)+"~"+GetVl("bank"+i)+"~"
   prm1=prm1+GetVl("snif"+i)+"~"+GetVl("tz"+i)+"~"
   prm1=prm1+GetVl("hesh"+i)+"~"+GetVl("chk"+i)+"~"
   prm1=prm1+Dat("DATPR"+i)+";"
   prm=prm+prm1
  } 

  //alert("SaveTmp.prm="+prm)

  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$PUTTMP^W4LCBCR(PRM)' varName='PRM' varValue='prm' />
  //alert("SaveTmp. a="+a)
  if ( isNaN(a) )
   {
    var msg=ParseTxt(a,";",1,1)
    var ID=ParseTxt(a,";",2,2)
    MsgA(msg)

    FocSelID(ID)

    return false
   }

  return true
}

function PayCrCard()
{
  if ( !SaveTmp('0') ) return ; 
  var prncsr='0' 

  <m:if expr='$$CSR^W4LCBCR'>
   prncsr='' 
  </m:if>

  setCookie("CBCSR"+GetJB(),prncsr,1)

  var hrf=HrefWithoutFirst(self)
  PutHrf("HREF",hrf)
  var itra=GetHTML("iditra")

  <m:if expr='$$NOMHB^W4CUST' >
   var topay=GetNumHTML("topay")
   itra=topay-GetNumHTML("total")
  </m:if>

  <m:if expr='$$CAJ^W4LKH=1'>
   PayCrCardOut()
   return
  </m:if>

  var carem='<m:out expr='$$CAREMOTE^W4L($G(%ARG("LKH")))' />'
  if ( carem == "1" )
  {
   PayCrCardRemote()
   return
  }

  var prm="w4lcbcr.PayCrCard;"+itra+";<m:out expr='$G(%ARG("LKH"))' />"

  //alert("prm="+prm)
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$CADFLT^W4LCBCR(PRM)' varName='PRM' varValue='prm' />

  self.location.replace("w4pay.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GET^%W1PRM("MSD")' />&VT=3&VZ=SUM&CB=1&LKH="+Cust())
}

function PayCrCardOut()
{
  var itra=GetHTML("iditra")

  <m:if expr='$$NOMHB^W4CUST' >
   var topay=GetNumHTML("topay")
   itra=topay-GetNumHTML("total")
  </m:if>

   var prm="w4lcbcr.PayCrCard"
   var viz=<m:serverExec expr='W +$$VZ^W4LCBCR' varName='PRM' varValue='prm' />
   viz=Trim(viz)
   var to="w4caj.jsp?JB="+GetJB()+"&SUM="+(+itra+(+viz))
   CallIfr(to,"ifr")
}

var shcarem=300 
var tt=null 

function PayCrCardRemote()
{
  var itra=GetHTML("iditra")

  <m:if expr='$$NOMHB^W4CUST' >
   var topay=GetNumHTML("topay")
   itra=topay-GetNumHTML("total")
  </m:if>

   if ( +itra == 0 )
   {
     itra=prompt(Txt4Msg("SUM2PAY"),"")
   }

   var prm="w4lcbcr.PayCrCardRemote"
   var hrf=self.location.href
   hrf=hrf.substring(0,hrf.lastIndexOf("/"))
   hrf=hrf+"/w4vvca.jsp?JB="+GetJB()+"&SUM="+itra+"&H2=<m:out expr='$P($H,",",2)' />"

   //alert("hrf="+hrf)
   var sbj="Input%20Credit%20Card%20Details"

   var bd="<div align='center' dir='RTL' style='font-size:22pt'>"
   bd=bd+"<m:out expr='$$H2U^%L1FRM($$^W3MSDG(1))' />"
   bd=bd+"<br><m:out expr='$$^%W1DICT("TOPAY")' /><br>"
   bd=bd+"<div style='border-radius:6px;background-color:black;color:white;width:140px;height:50px'>" 
   bd=bd+Fmt(itra,2)+"</div><br>" 
   bd=bd+"<a href='"+hrf+"'><m:out expr='$$^%W1DICT("CLICKHERE")' /></a></div>"
   
   var to='<m:out expr='$$EMAIL^W4L($G(%ARG("LKH")))' />'
   to=prompt(Txt4Msg("EMAILADDRESS"),to)
   if ( to == "" ) return 

   var prm="=TO="+to+"=HD="+sbj+"=BD="+bd
   var a=<m:serverExec expr='D PUT^%W1PRM("CAREMOTE",0) W $$CMD^W4MAIL(PRM)' varName='PRM' varValue='prm' />

   if ( a !== '1' ) { Wait4AnsCrCardRemote() ; return }
   //else { MsgA("Error :"+a ) }
   return
}

function Wait4AnsCrCardRemote()
{ 
  MsgI("<br><br>"+shcarem,"","","","","","",1.5)
  
  var prm="Wait4AnsCrCardRemote"
  var a=<m:serverExec expr='D PUT^%W1PRM("CB",1) W +$$GETP^%W1PRM("CAREMOTE")' varName='PRM' varValue='prm' />
  if ( a == "1" )
  {
   ifrHide('MUST','ifrmsg')
   var tz=<m:serverExec expr='W +$$GET^W4TMPPAY(3,"IDNUMBER")' varName='PRM' varValue='prm' />
   if ( !isNaN(tz) && tz.length > 7 && GetVl("TZ").length < 8 )
   {
     GetId("TZ").value=tz
   }

   to="w4paycb.jsp?JB="+GetJB()+"&DEL=&LKH=<m:out expr='$G(%ARG("LKH"))' />&REMOTE=1"
   CallIfr(to,"cabg","",-10)
 
   var to="w4paycamsg.jsp?JB="+GetJB()+"&DEL="
   CallIfr(to,"camsg",self,100)
   
   return
  }
  
  shcarem=shcarem-1
  if ( shcarem > 0 ) { tt=setTimeout('Wait4AnsCrCardRemote()',1000); return }
    
  MsgI("NOANSWER")
  var a=<m:serverExec expr='D PUT^%W1PRM("CAREMOTE",-1) W 1' varName='PRM' varValue='prm' />
  if ( tt ) clearTimeout(tt)
}

function MsgCancel()
{
  if ( tt ) clearTimeout(tt)

  shcarem=0
  var prm="w4lcbcr.MsgCancel"
  //var a=<m:serverExec expr='W +$$GETP^%W1PRM("CAREMOTE")' varName='PRM' varValue='prm' />
  //if ( a < 0 ) return 
  a=<m:serverExec expr='D PUT^%W1PRM("CAREMOTE",-1) W 1' varName='PRM' varValue='prm' />
  if ( tt ) clearTimeout(tt)
  MsgA("ACTIONCANCELLED")
}

function MsgCaClose(prm) // -- End Credit Card processing ( w4camsg.jsp )
{
  if ( typeof prm == 'undefined' ) prm=0

  var prm1="w4lcbcr.MsgCaClose"

  var cbvz=<m:serverExec expr='W $S($$^W4S21=0:1,1:2)' varName='PRM1' varValue='prm1' />
  //alert("cbvz="+cbvz)

  if (cbvz == '1' ) // Receipt & CrCard not pass
  { 
    parent.location.replace("w4lcbcr.jsp?JB="+GetJB()+"&LKH=<m:out expr='$G(%ARG("LKH"))' />&VZOK=0")
    return
  }

  if ( cbvz == '2' ) // Receipt & CrCard pass
  {
    var to="w4lcbcr.jsp?JB="+GetJB()+"&LKH=<m:out expr='$G(%ARG("LKH"))' />&VZOK=1"
    //alert("to="+to)
    parent.location.replace(to)
    return
  }

  GetId("camsg").style.visibility="hidden"
  GetId("cabg").style.visibility="hidden"
}

function ShowAccounts(el,nomst)
{
 if ( el== undefined || el == null ) return
 if ( el.value.length >0 ) return

 if ( nomst > 1)
 {
  document.getElementById("bank"+nomst).value=document.getElementById("bank"+(nomst-1)).value
  document.getElementById("snif"+nomst).value=document.getElementById("snif"+(nomst-1)).value
  document.getElementById("tz"+nomst).value=document.getElementById("tz"+(nomst-1)).value
  document.getElementById("hesh"+nomst).value=document.getElementById("hesh"+(nomst-1)).value
  var chkp=document.getElementById("chk"+(nomst-1)).value
  if ( !isNaN(chkp) )
  {
   var chkn=+chkp+1
   chkn=DopZero(chkn,chkp.length)
   //alert("chkn="+chkn+"  chkp.length="+chkp.length)
  }
  document.getElementById("chk"+nomst).value=chkn

  var datp=GetVl("DATPR"+(nomst-1)+"IDdd")+"."
  datp=datp+GetVl("DATPR"+(nomst-1)+"IDmm")+"."
  datp=datp+GetVl("DATPR"+(nomst-1)+"IDyy")
  //alert("datp="+datp)

  var prm="w4lcbcr.ShowAccounts;"+datp
  var datpr=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$NEXTM^%L1DC(PRM)' varName='PRM' varValue='prm' />
  //alert("datpr="+datpr)
  document.getElementById("DATPR"+nomst+"IDdd").value=datpr.substr(0,2)
  document.getElementById("DATPR"+nomst+"IDmm").value=datpr.substr(3,2)
  document.getElementById("DATPR"+nomst+"IDyy").value=datpr.substr(6,2)
  return
 }

 <m:if expr='$$^W4LKHCSR&($G(%ARG("LKH"))=$$LKHDFLT^W4LKHCSR)' >
 return
 </m:if>

 noIfrHide=0;
 var fr=document.getElementById("ifr")
 var to="w4accounts.jsp?JB="+GetJB()+"&NOMST="+nomst+"&STRING=<m:out expr='$G(%ARG("LKH"))'/>"
 fr.src=to
 //alert("src="+fr.src)
 fr.style.left="150px"
 fr.style.width="480px"
 fr.style.height="220px"
 fr.style.top="400px"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function Back()
{
  //alert("Back")

  <m:if expr='$G(%ARG("WIN"))="IFR"&(+$$NOMHB^W4CUST=0)' >
    parent.ifrHide("MUST")
    return
  </m:if>

  <m:if expr='$$NOMHB^W4CUST' >
    var lkh='<m:out expr='$G(%ARG("LKH"))' />'
    var to="w4lhb.jsp?JB="+GetJB()+"&FIRST=1"
    to=to+"&LKH="+lkh+"&CODE="+lkh
    parent.location.replace(to)
    return
  </m:if>

  <m:if expr='$$HMK^W4LHB' >
  if (!SaveTmp('0')) {return;}
  </m:if>

  <m:if expr='$$^W4NOBACK' >
   return
  </m:if>


  var win=self

  if ( BackHref("HRFCB",win) ) return;

  var to="w4lhb.jsp?JB="+GetJB()+"&LKH="+Cust()+"&CB=1"
  //alert("to="+to)

  win.location.replace(to) ;
  return;
} 

function SumCh()
{
  var sumch=0
  var tbl=GetId("TblRcpBd")
  for ( i=1 ; i < tbl.rows.length; i++)
  {
    sumch=sumch+(+GetVl("sum"+i))
  }
  return sumch
}

function Cust()
{
 return "<m:out expr='$G(%ARG("LKH"))' />"
}

function NomCb()
{
 return "<m:out expr='$G(%ARG("NOM"))' />"
}

function NikMas()
{
 var a=GetVl("nikmas")
 if (a == "" || isNaN(a) ) { a=0 }
 return a 
}

function Cash()
{
 var a=GetVl("cash")
 if (a == "" || isNaN(a) ) { a=0 }
 return a 
}

function Vz()
{
 var prm="w4lcbcr.Vz"
 var a=<m:serverExec expr='W $J($$VZ^W4LCBCR,2,2)' varName='PRM' varValue='prm' />
 return a 
}

function ToPay()
{
 var a="<m:out expr='$J($$TOPAY^W4LCBCR(+$G(%ARG("NOM"))),2,2)' />"
 return a 
}

function Comment()
{
 return GetVl("comment")
}

function Submit(cust,csrprn)
{
 if ( !SaveTmp('1') ) return ;
 setCookie("CBCSR"+GetJB(),csrprn)
 SaveReceipt(cust) 
}


function SaveReceipt(cust)
{
 var tz=GetVl("TZ")
 var prm="w4lhbnew.Submit;"+tz
 var errtz=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$^W4TZ(PRM)' varName='PRM' varValue='prm' />
 errtz=Trim(errtz)
 if ( errtz == '0' || tz == "" ) 
 {
   var res=confirm(Txt4Msg("ERRTZ"))
   if (!res) { GetId("TZ").focus() ; return }
 } 

 var prm="w4lcbcr.SaveReceipt;"+cust+";"+tz
 //alert("prm="+prm)
 <m:if expr='$$HMK^W4LHB' >
  var Nom=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$PUT^W4LCBCR(PRM)' varName='PRM' varValue='prm' />

  Nom=Trim(Nom)
  if ( Nom.indexOf(";") > -1 )
  {
   var odef=ParseTxt(Nom,";",2,2)
   Nom=ParseTxt(Nom,";",1,1)
   MsgI("BIGODEF",odef)
   Sleep(3)
  }

  if (isNaN(Nom)) // -- Error
  {
   MsgA(Nom);
   //alert(1)
   Back()
   return false ;
  }
 </m:if>

 <m:if expr='+$$HMK^W4LHB=0&($G(%ARG("VP"))="")' >
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$VLD^W4LCBCR(PRM)' varName='PRM' varValue='prm' />
  a=Trim(a) 
  //alert("SaveReceipt.VLD.a="+a)
  if (isNaN(a)) // -- Error
  {
   MsgA(a);
   return false ;
  }

 <m:if expr='+$G(%ARG("NOM"))=0'>

  <m:if expr='$$NOMHB^W4CUST'>
   PayOneInvoice(cust,'<m:out expr='$$NOMHB^W4CUST' />')
   return
  </m:if>

  CloseInvoices(0)
 </m:if>  

 return true
  
 </m:if>

 <m:if expr='$$HMK^W4LHB' >
  PrintHmk(Nom)
  return true
 </m:if>

 return true
}

function PayOneInvoice(cust,nomhb)
{
 var sumpaid=GetNumHTML("total")
 var sumhb=<m:out expr='+$$SUMHB^W4CUST' />

 //alert ("sumpaid="+sumpaid+" sumhb="+sumhb)
 if ( +sumpaid < sumhb )
  {
    if ( !confirm (Txt4Msg("PAYMENTLESSAMOUNT",Fmt(sumpaid,2)+";"+Fmt(sumhb,2)))) { return }
  }

 if ( +sumpaid > +sumhb )
  {
    MsgA("PAYMENTGREATAMOUNT",Format(sumpaid,2)+";"+Fmt(sumhb,2))
    return
  }

 if ( typeof print == "undefined" ) print='0'

 var prm="w4lcbcr.PayOneInvoice;"+cust+";0;"+nomhb+"~"+sumpaid+";"
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$PUT^W4CBHB(PRM)' varName='PRM' varValue='prm' />
 //alert("a="+a)
 if (isNaN(a))
 {
   MsgA(a);
   return ;
 }

 var nomcb=a

 to=self.location.href
 to=HrefWithoutPrmS(to,"&NOM")
 to=HrefWithoutPrmS(to,"&PRINT")
 to=HrefWithoutPrmS(to,"&SUM")
 to=HrefWithoutPrmS(to,"&WIN")

 to=to+"&NOM="+nomcb+"&WIN=<m:out expr='$G(%ARG("WIN"))' />"

 <m:if expr='+$G(@$$^W4PRM@("NOPCCB"))=0'>
  to=to+"&PRINT=1"
 </m:if>

 //alert("to="+to)

 self.location.replace(to)
  
}


function Print(cust,Nom,dop,win)
{
 if ( typeof win == 'undefined' ) win=self
 if ( typeof (dop) == 'undefined' ) dop=""
 var to="w4lcbcr.jsp?JB="+GetJB()+"&LKH="+cust+"&NOM="+Nom+"&PRINT=1&NOCSR=1"+dop
 //alert("to="+to)
 win.location.replace(to)
}

function PrintMkr(nom)
{
 <m:if expr='$$^W4HBMAIL($G(%ARG("LKH")))' >
   var sndmail=confirm(Txt4Msg("SEND2MAIL?"))
   if ( sndmail)
   {
    var prm='<m:out expr='$G(%ARG("LKH"))'/>;<m:out expr='$G(%ARG("NOM"))' />;<m:out expr='$$GETP^%W1PRM("VD")' />'
    var a=SendMail("Receipt "+nom,nom,"CB")
    //alert("a="+a)
    if ( a=='0' )
    { 
      KillMkr()
      PRINTDELAY=1000
      return
     }

     csr='0'
   }  // -- sndmail
 </m:if> // --- HB2EMAIL

 KillMkr()

 <%@ include file="w4nohd.jsp" %>
 ChangeFontSize(-1)
 self.print()
 ChangeFontSize(1)
 return
}

function CSRPrint(Nom)
{
 //alert("CSRPrint")
 var prm="w4lcbcr;"+Nom
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$CSRPRINT^W4LCBCR(PRM)' varName='PRM' varValue='prm' />
 MsgIfr(self,"ifrmsg","RCPPRINTED","","","","","",300)
 KillMkr()
}

function CloseInvoices(Nom,dop)
{
  if ( typeof dop == 'undefined' ) dop=''
  var back=HrefWithoutFirst(self)
  setCookie("BACK2CB"+GetJB(),back,1)

  PutHrf("HRFCBHB",HrefWithoutFirst(self))

  self.location.replace("w4cbhb.jsp?JB="+GetJB()+"&LKH="+Cust()+"&NOMCB="+Nom+dop)
}

function ShowInvoices(cust,Nom)
{
  PutHrf("HRFCBHB",HrefWithoutFirst(self))
  self.location.replace("w4cbhb.jsp?JB="+GetJB()+"&LKH="+cust+"&NOMCB="+Nom+"&SHOW=1")
}

function ShowArmInvoice(Nom,cust)
{
 var to="w4hsbyvw.jsp?JB="+GetJB()+"&NOM="+Nom+"&LKH="+cust+"&BACK=w4lcbcr;NOM="+NomCb()
 self.location.replace(to)
}

function ShowInvoice(Nom,cust)
{
 var to="w4lhbvw.jsp?JB="+GetJB()+"&NOM="+Nom+"&LKH="+cust+"&BACK=w4lcbcr;NOM="+NomCb()
 self.location.replace(to)
}


function Delete()
{
 var sure=confirm(Txt4Msg("AREYOUSURE"))
 if (!sure) return;

 var prm="w4lcbcr.Delete;"+NomCb()
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$DELETE^W4LCBCR(PRM)' varName='PRM' varValue='prm' />
 a=ClrJSON(a)
 a=Trim(a)

 //alert("a="+a)
 if ( isNaN(a) )
  {
   if ( ParseTxt(a,";",1,1) == "ERROR" && ParseTxt(a,";",3,3) !=="" )  
   { a=ParseTxt(a,";",3,3) }
    var sta= ParseTxt(a,";",2,2)
    if ( sta == "003" ) 
    {
      var prm=ParseTxt(a,";",4,4)
      var prm1=ParseTxt(prm,"^",1,1)
      var prm2=ParseTxt(prm,"^",2,2)
      MsgIfr(self,"ifrmsg","AUTHNOSHVA",prm1+"<>"+prm2,"","","","4",300)
      return
    }
    MsgIfr(self,"ifrmsg","<!>"+a,"","","","","",300)
    return
  }
  
 
  MsgA("DELETINGRECEIPTNUMBER",a)
  //alert(2)

  Print("<m:out expr='$G(%ARG("LKH"))' />",a,"&DEL=1",parent)
  //Back()
}

function KillMkr()
{
 var prm="KillMkr"
 var a=<m:serverExec expr='D KILL^%W1PRM("MKRYD") W 1' varName='PRM' varValue='prm' />
}

function CSRPrintMkr()
{
   PRINTDELAY=1000
   setCookie("CBCSR"+GetJB(),"",0)
   //alert("CSRPrint - Makor") 
   CSRPrint('<m:out expr='$G(%ARG("NOM"))' />')
   KillMkr()
   Back()
}

function OnLoad()
{
 //alert("Load")

 var prm="w4lcbcr.OnLoad"
 var delcb=<m:serverExec expr='W $$GETP^%W1PRM("MKRYD")' varName='PRM' varValue='prm' />
 delcb=Trim(delcb)

 if ( delcb == 'DELCB' )
 { 
  prm="w4lcbcr.OnLoad-1"
  KillMkr()
  setTimeout(function(){Back()},PRINTDELAY)
  return
 }
 if ( delcb !=="" & getCookie("CBCSR"+GetJB()) == '1' )
 {
   CSRPrintMkr()
   return
 }

 var PRINT=<m:out expr='+$G(%ARG("PRINT"))' />
 var printcsr=getCookie("CBCSR"+GetJB())
 //alert("printcsr="+printcsr)

 <m:if expr='+$G(%ARG("NOM"))=0'>
  printcsr=""
  setCookie("CBCSR"+GetJB(),"",0)
 </m:if>

 if ( PRINT !== 0 || printcsr == '1' || printcsr == '2' )
 {
  <%@ include file="w4nohd.jsp" %>
  //alert("MKRYD=<m:out expr='$$GET^%W1PRM("MKRYD")' />")

  <m:if expr='$$GET^%W1PRM("MKRYD")=($G(%ARG("NOM"))_"CB")&(+$$NOPCCB^W4PRM=0)' >

   if ( printcsr !== null && printcsr !== undefined ) 
   {
    <m:if expr='$$CSR^W4LCBCR' >
    if ( printcsr !== '0' && printcsr !== '1' )
     {
      <m:if expr='$$NOBIGMDP^W4PRM'>
        printcsr='2'
      </m:if>

      while ( printcsr !== '1' && printcsr !=='2' )
      {
       printcsr=prompt(Txt4Msg("PRINTCSRORBIG"))
      } 
      printcsr=+printcsr-1
      printcsr=printcsr+""
     }
    </m:if> // -- CSR^W4LCBCSR

    if ( printcsr == '1' ) // madpeset kupa
    {
     CSRPrintMkr()
     return
    } 
   } // -- was Cookie for printcsr

   <m:if expr='$$CSR^W4LCBCR' >
   if ( printcsr == null || printcsr == undefined) 
   {
     printcsr='0'
     while ( printcsr !== '1' && printcsr !=='2' )
     {
      printcsr=confirm(Txt4Msg("PRINTCSRORBIG"))
     } 
     if ( printcsr == '2' ) // -- CSR
     {
      CSRPrintMkr()
      return
     }
   }
   </m:if> // ----  CSR^W4LCBCSR

   // ------- madpeset dohot
   DivBut("hidden")
   PrintMkr('<m:out expr='$G(%ARG("NOM"))' />')
   var prm='w4lcbcr.Print'

   <m:if expr='$G(@$$^W4PRM@("NOCBET"))' >
    setTimeout(function(){Back()},PRINTDELAY)
    return
   </m:if>

   setTimeout(function(){ self.location.reload() },PRINTDELAY)
   return 
  </m:if> // --- END PRINT MAKOR

  //alert('print-copy') // --- HAETEK or NOPCCB
  DivBut("hidden")

  ChangeFontSize(-1)

  self.print()
  KillMkr()
  
  setTimeout(function(){Back()},PRINTDELAY)
  return 
 } // ------------------------ PRINT

 if ( GetId("sum1") !== null && GetId("sum1") !== undefined )
 {
  if ( GetVl("sum1") == "" ) GetId("sum1").focus()
 } 

 scrollTo(0,1000)
}

function OnUnload()
{
 var prm='w4lcbcr.OnUnload'
 var a=<m:serverExec expr='K @$$^W4MAIN("TMP") W 1' varName='PRM' varValue='prm' />
}

</script>
</head>

<body onLoad='OnLoad()' onMouseDown='ifrHide()' onKeyDown='ifrHide()' onKeyPress='OnKeyPress(event)' onUnload='OnUnload()' >

 <div align="center"
  <m:if expr='$G(%ARG("WIN"))="IFR"' >
   style="background-color:white"
  </m:if>
 >
 <m:if expr='$$LOGO^W4KOTHSB=0&(+$$NOHD^W4PRM=0)' >
  <%@ include file="w4myhd.jsp" %>
 </m:if>

 <m:exec expr='D ^W4LCBCR' />
 <br />
</div>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
 <iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
 <iframe name="cwindow" id="cabg" class="ifr"></iframe>
 <iframe name="cwindow" id="camsg" class="ifr"></iframe>

</m:session>
</body>
</html>


















































































































































































