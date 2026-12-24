<html>
<!-- -------------------- w4lcbcr.jsp ---------------- -->
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS I $G(%ARG("FIRST")) D INIT^W4LCBCR' />

<style>
 td { color:black }
</style>

<script>

<%@ include file="w1proc.jsp" %>

<m:exec expr='D FORMAT^%W1JS,PARSE^%W1JS' />

var noIfrHide=0;
var colst=10

function OnKeyPress(e)
{
 var cd=0
 if ( e.keyCode) { cd= e.keyCode }
 if ( e.which ) { cd = e.which }
 //alert("cd="+cd)
 if (!cd) return
 if ( cd == 113 )
 { FocSelID("cash") ; ProcDelay(); return }
 if ( cd == 114 )
 { PayCrCard() ; ProcDelay(); return }
}

function ChangeCheckCheck()
{
 var prm="w4lcbcr.ChangeCheckCheck;"+GetVl("chkdet")
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("CHKDET",PRM) W 1' varName='PRM' varValue='prm' />
}

function HMK()
{
 <m:if expr='$$GET^%W1PRM("VD")["HMK"' >
  return true
 </m:if>

 return false
}

function ChangeSum(nom)
{
   var sumch=SumCh()
   var tot=sumch+(+Cash())+(+NikMas()+(+Vz()))
   var itra=ToPay()-tot
  
   if ( GetId("sumch") !== null && GetId("sumch") !== undefined )
   {
    GetId("sumch").innerHTML=Format(sumch,2)
    GetId("total").innerHTML=Format(tot,2)
   }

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

function SaveTmp(chkzero)
{
  var tbl=GetId("TblRcpBd")
  var prm="w4lcbcr.SaveTmp;"+Cust()
  prm=prm+";"+Cash()
  prm=prm+";"+NikMas()
  prm=prm+";"+U2L(ClWeb(Comment()))
  prm=prm+";"+chkzero+";"+GetVl("chkdet")+";"+GetVl("chkprv")+";"
  
  var prm1=""
  for ( i=1 ; i < tbl.rows.length; i++)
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
  var hrf=HrefWithoutFirst(self)
  PutHrf("HREF",hrf)
  var itra=GetHTML("iditra")

  <m:if expr='$$CAJ^W4LKH'>
   var prm="w4lcbcr.PayCrCard"
   var viz=<m:serverExec expr='W +$$VZ^W4LCBCR' varName='PRM' varValue='prm' />
   viz=Trim(viz)
   var to="w4caj.jsp?JB="+GetJB()+"&SUM="+(+itra+(+viz))
   CallIfr(to,"ifr")
   return
  </m:if>

  var prm="w4lcbcr.PayCrCard;"+itra
  //alert("prm="+prm)
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D CLEAR^W4PAYKB D PUT^W4TMPPAY(3,"SUM",PRM) W 1' varName='PRM' varValue='prm' />
  self.location.replace("w4pay.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GET^%W1PRM("MSD")' />&VT=3&VZ=SUM&CB=1&LKH="+Cust())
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
   <m:if expr='$G(%ARG("WIN"))="IFR"' >
    parent.ifrHide("MUST")
    return
   </m:if>

  <m:if expr='$$HMK^W4LHB' >
  if (!SaveTmp('0')) {return;}
  </m:if>

  //alert("Back")
  var prm='w4lcbcr.Back';
  if ( BackHref("HRFCB") ) return;

  self.location.replace("w4lhb.jsp?JB="+GetJB()+"&LKH="+Cust()+"&CB=1");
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

function Submit(cust,csr)
{
 if (typeof csr == 'undefined' ) csr='0'

 if ( !SaveTmp('1') ) return ;

 if ( csr == '1' )
 {
  setCookie("CSRcvPrint"+GetJB(),1,1)
 }
 else { setCookie("CSRPrint"+GetJB(),0,0) }

 SaveReceipt(cust)
}


function SaveReceipt(cust)
{
 var prm="w4lcbcr.SaveReceipt;"+cust+";"+GetVl("TZ")
 //alert("prm="+prm)
 var Nom=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$PUT^W4LCBCR(PRM)' varName='PRM' varValue='prm' />

 Nom=Trim(Nom)
 if ( Nom.indexOf(";") > -1 )
 {
   var odef=ParseTxt(Nom,";",2,2)
   Nom=ParseTxt(Nom,";",1,1)
   MsgI("BIGODEF",odef)
   Sleep(3)
 }

 //alert("Nom="+Nom)

 if (isNaN(Nom)) // -- Error
 {
   MsgA(Nom);
   //alert(1)
   <m:if expr='+$$HMK^W4LHB=0' >
   Back()
   </m:if>
   return false ;
 }

 <m:if expr='+$$HMK^W4LHB=0&($G(%ARG("VP"))="")' >
  CloseInvoices(Nom)
  return true
 </m:if>

 <m:if expr='$$HMK^W4LHB' >
  PrintHmk(Nom)
  return true
 </m:if>

 return true
}

function Print(cust,Nom,dop)
{
 if ( typeof (dop) == 'undefined' ) dop=""
 var to="w4lcbcr.jsp?JB="+GetJB()+"&LKH="+cust+"&NOM="+Nom+"&PRINT=1"+dop
 self.location.replace(to)
}

function CSRPrint(Nom)
{
 var prm="w4lcbcr;"+Nom
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$CSRPRINT^W4LCBCR(PRM)' varName='PRM' varValue='prm' />
 MsgIfr(self,"ifrmsg","RCPPRINTED","","","","","",300)
}

function PrintHmk(Nom)
{
 //alert("PrintHmk.Nom="+Nom)
 <m:if expr='$$DOCCSR^W4LKHCSR' >
  var prm="w4lcbcr.PrintHmk;"+Nom+";HMK" 
  //alert("PrintHmk: prm="+prm)
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$^W4PCHMK(PRM)' varName='PRM' varValue='prm' />
  a=Trim(a)
  //alert("PrintHmk: a="+a)
  if ( a !== "OK" )
  {
   MsgA(a)
  }

  <m:if expr='+$$HMK^W4LHB=1' >
   BackHref("HRFHBY")
   return 
  </m:if>
  
  BackHref("HRFHB")
  return
 </m:if>

 var to="w4hmkvw.jsp?JB="+GetJB()+"&NOM="+Nom+"&PRINT=1"
 self.location.replace(to)
}

function CloseInvoices(Nom,dop)
{
  if ( typeof dop == 'undefined' ) dop=''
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
 a=Trim(a)
 //alert("a="+a)
 if ( isNaN(a) )
  {
   if ( ParseTxt(a,";",1,1) == "ERROR" && ParseTxt(a,";",3,3) !=="" )  
   { a=ParseTxt(a,";",3,3) }
    
   MsgIfr(self,"ifrmsg",ClWeb(a),"","","","","",300)
   return
  }
  
 
  MsgA("DELETINGRECEIPTNUMBER",a)
  //alert(2)

  Print("",a,"&DEL=1")
  //Back()
}

function OnLoad()
{
 //alert("Load")
 <m:if expr='$G(%ARG("VZOK"))' > // -- After succesful cred.card payment
  SaveReceipt('<m:out expr='$G(%ARG("LKH"))' />')
  return
 </m:if>

 var prm="w4lcbcr.OnLoad"
 var delcb=<m:serverExec expr='W $$GET^%W1PRM("MKRYD")' varName='PRM' varValue='prm' />
 delcb=Trim(delcb)
 //alert("delcb="+delcb)
 if ( delcb == 'DELCB' )
 { 
  prm="w4lcbcr.OnLoad-1"
  var a=<m:serverExec expr='D KILL^%W1PRM("MKRYD") W 1' varName='PRM' varValue='prm' />
  setTimeout("Back()",1000)
  return
 }

 <m:if expr='$G(%ARG("PRINT"))' >
  <m:if expr='$$NOHD^W4PRM' >
   GetId("myhd").style.visibility="hidden"
  </m:if>

  self.print()

  <m:if expr='$$GET^%W1PRM("MKRYD")=($G(%ARG("NOM"))_"CB")' >
   var prm='w4lcbcr.Print'
   var a=<m:serverExec expr='D KILL^%W1PRM("MKRYD") W 1' varName='PRM' varValue='prm' />
   setTimeout("self.location.reload()",3000)
   return 
  </m:if>
  setTimeout("Back()",3000)
  return 
 </m:if>

 //FocSelID("custcd")
 if ( GetId("sum1") !== null && GetId("sum1") !== undefined )
 {
  if ( GetVl("sum1") == "" ) GetId("sum1").focus()
 } 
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
  <%@ include file="w4myhd.jsp" %>

  <m:exec expr='D ^W4LCBCR' />
  <br />
 </div>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
 <iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































