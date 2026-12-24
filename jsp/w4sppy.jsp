<html>
<!-- -------------------- w4sppy.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS I $G(%ARG("FIRST")) D INIT^W4SPPY' />

<style>
 td { color:black }
</style>

<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="w4procl.jsp" %>

<m:exec expr='D FORMAT^%W1JS,PARSE^%W1JS' />

var noIfrHide=0;
var colst=10

function OnKeyPress(ev)
{
 var sbm=GetId("sbm")
 if ( sbm == null || sbm == undefined ) return
 var cd=ev.keyCode
 if (!cd) cd=ev.which
 if ( EnterPressed(cd) ) { SubmSum() ; return }
}

function SubmSum()
{
 var vl=GetVl("topay")
 if ( isNaN (vl) ) 
 {
  MsgA("SUMWRONG")
  GetId("topay").focus()
  return
 }

 if ( +vl==0  ) 
 {
  MsgA("NOZERO")
  GetId("topay").focus()
  return
 }

 var hrf=HrefWithoutFirst()
 hrf=HrefWithoutPrmS(hrf,"&ADV")
 hrf=hrf+"&SUMADV="+vl
 self.location.replace(hrf)
}

function ColPm()
{
 var colpm=GetVl("colpm")
 if ( isNaN(colpm) ) { GetId("colpm").value="" ; return }

 if ( colpm > 0 )
  {
    GetId("firstdetails").style.visibility="visible"
    SetSugt1('1')
  }
} 

function SetSugt1(pr)
{
  var sugt=GetVl("sugt")
  if ( typeof pr == 'undefined' ) pr='0'

  var total=GetId("total")
  var itra=GetId("iditra")

  if ( total !== null && total !== undefined ) total.innerHTML="0.00"
  if ( itra !== null && itra !== undefined ) itra.innerHTML="0.00"
  var cash=GetId("cash")
  if ( cash !== null && cash !== undefined ) cash.value=0
  var prm="" 
  var a=<m:serverExec expr='K @$$^W4MAIN("TMPY")@("C") W 1' varName="PRM" varValue="prm" />
  
  var dopaym=GetId("DoPaym")
  if ( dopaym !== null && dopaym !== undefined )
  {
    dopaym.style.visibility="visible"
  }

  var submit=GetId("Submit")
  if ( submit !== null && submit !== undefined )
  {
    submit.style.visibility="hidden"
  }

  var prm='w4sppy.ColPm;'+sugt

  GetId("firstnm").innerHTML=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SUGT1^W4SPPY(PRM)' varName='PRM' varValue='prm' />
  GetId("first").maxLength=10

  if ( pr == '0' )
   { GetId("first").value=""
     GetId("TblPymDiv").style.visibility="hidden"
   }
  if ( sugt == 2 )
   {
    GetId("first").maxLength=4
   }

  if ( sugt == 3 )
   {
    GetId("colpm").disabled=true
   }

  GetId("sugt1").innerHTML=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SUGT1^W4SPPY(PRM,1)' varName='PRM' varValue='prm' />
}

function DoPayments()
{
 var sugt=GetVl("sugt")

 GetId("TblPymDiv").style.visibility="visible"

 var colst=GetVl("colpm")
 var href=HrefWithoutFirst(self)
 href=ParseTxt(href,"&FIRSTDAT",1,1)
 href=ParseTxt(href,"&COLPM",1,1)
 //alert("href="+href) 
 var firstdat=GetVl("firstdate")
 var firstnum=GetVl("first")
 //alert("sugt="+sugt)

 if ( (firstnum == "" || isNaN(firstnum )) && +sugt == 1 )
 {
   MsgA("FIRSTCHECKNUMBERMUSTBEFILLED")
   GetId("first").focus()
   return
 }

 if ( (firstnum == "" || isNaN(firstnum )) && +sugt == 2 )
 {
   MsgA("LAST4DIGITSCARDMUSTBEFILLED")
   GetId("first").focus()
   return
 }

 var ahnik=GetNumHTML("ahnik")
 var nh=GetVl("NH")
 var datt=GetVl("paymdate")
 var sugt=GetVl("sugt")
 var chkchk=GetVl("chkdet")
 var mz=GetVl("cash")

 self.location.replace(href+"&COLPM="+colst+"&FIRSTDAT="+firstdat+"&FIRSTNUM="+firstnum+"&AHNIK="+ahnik+"&NH="+nh+"&DATT="+datt+"&SUGT="+sugt+"&CHKDET="+chkchk+"&MZ="+mz)
}


function ChangeCheckCheck()
{
 var prm="w4sppy.ChangeCheckCheck;"+GetVl("chkdet")
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("CHKDET",PRM) W 1' varName='PRM' varValue='prm' />
}

function VisBut(vl)
{
  var Submit=GetId("Submit")
  if ( Submit !==null && Submit !== undefined )
  {
   Submit.style.visibility=vl
  }
}

function ChangeSum(nom)
{
  var topay=ToPay()
  if ( !isNaN(nom) )
  {
   var sum=GetVl("sum"+nom)
   sum=sum.replace(",",".")
   GetId("sum"+nom).value=sum

   var ahnik=GetNumHTML("ahnik")
   var nicuy=Format(sum*ahnik/(100+ahnik),2)
   GetId("nicuy"+nom).value=nicuy
   GetId("netto"+nom).value=Format(sum-nicuy,2)

   var itra=+GetNumHTML("iditra")

   var sumcho=GetNumHTML("sumch")

   var colpm=<m:out expr='+$G(%ARG("COLPM"))' />
   //alert("nom="+nom+"  colpm="+colpm+" itra="+itra +" sumcho="+sumcho)
   
   if ( colpm - nom > 0 && ( itra < 0.02 && itra > -0.02 ) )
   {
     var i,sum1,nic1,net1,sumlf,tb
     var tb=GetId("TblPymBd")

     sumlf=0
     var a,prm
     for ( i=1 ; i<(+nom+1) ; i++ )
     {
      sumlf=sumlf+(+GetVl("sum"+i))
     }

     sum1=(sumcho-sumlf)/(colpm-nom)

     for ( i=nom+1 ; i<tb.rows.length-1 ; i++ )
     { 
      GetId("sum"+i).value=Format(sum1,2)
      nicuy=Format(sum1*ahnik/(100+ahnik),2)
      GetId("nicuy"+i).value=nicuy
      GetId("netto"+i).value=Format(sum1-nicuy,2)
      prm=i+";"+GetVl("sum"+i)+";"+GetVl("nicuy"+i)+";"+GetVl("netto"+i)
      //alert("prm="+prm)
      a=<m:serverExec expr='W $$CHNSUM^W4SPPY(PRM)' varName='PRM' varValue='prm' />
      //alert("a="+a)
     }
   }
  } //---------------- end if !isNaN

  var sumch=SumCh()

  var tot=sumch+(+Cash())+(+NikMas())
  var itra=topay-tot
 
  GetId("sumch").innerHTML=Format(sumch,2)
  GetId("total").innerHTML=Format(tot,2)

  //alert("topay="+topay+" tot="+tot+" itra="+itra)

  var iditra=GetId("iditra")
  if ( iditra !== null && iditra !== undefined )
  {
   iditra.innerHTML=Format(itra,2)
  }

}

function ChangeValue(sh,j)
{
 var prm=GetVl("sum"+sh)+"~"+GetVl("nicuy"+sh)
 prm=prm+"~"+GetVl("netto"+sh)+"~"+GetVl("check"+sh)
 prm=prm+"~"+Dat("DATPR"+sh)
 prm="w4sppy.ChangeValue;"+sh+";"+prm

 //alert("w4sppy.ChangeValue.prm="+prm)

 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$PUTC^W4SPPY(PRM)' varName='PRM' varValue='prm' />

 if (+sh == 1 )
 { 
  GetId("first").value=GetVl("check"+sh)
 }
}

function Nom()
{
 return "<m:out expr='$G(%ARG("NOM"))' />"
}

function SaveTmp(chkzero)
{
  var tot=GetNumHTML("total")
  if ( +tot == 0 ) { MsgA("ZEROPAYSUM") ; return }

  var tbl=GetId("TblPymBd")
  var prm="w4sppy.SaveTmp;"+Nom()
  prm=prm+";"+GetVl("colpm")
  prm=prm+";"+GetVl("firstdat")
  prm=prm+";"+GetVl("firstnum")
  prm=prm+";"+GetVl("NH")
  prm=prm+";"+GetVl("paymdate")
  prm=prm+";"+GetVl("sugt")
  prm=prm+";"+GetVl("cash")
  prm=prm+";"+GetVl("chkdet")
  
  //alert("SaveTmp:prm="+prm)
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$PUTTMP^W4SPPY(PRM)' varName='PRM' varValue='prm' />
  //alert("SaveTmp. a="+a)
  if ( isNaN(a) )
   {
    var msg=ParseTxt(a,";",1,1)
    var prm=ParseTxt(a,";",2,2)
    var ID=ParseTxt(a,";",3,3)
    MsgA(msg,prm)

    FocSelID(ID)

    return false
   }

  return true
}

function ShowAccounts(el,nomst)
{
 if ( el== undefined || el == null ) return
 if ( el.value.length >0 ) return

 noIfrHide=0;
 var fr=document.getElementById("ifr")
 var to="w4accounts.jsp?JB="+GetJB()+"&NOMST="+nomst+"&STRING=<m:out expr='$$GET^%W1PRM("MSD")'/>"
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

  //alert("Back")
  var prm='w4sppy.Back';

  if ( BackHref("HRFHBPY") ) return;

  return;
} 

function SumCh()
{
  var sumch=0
  var tbl=GetId("TblPymBd")
  for ( i=1 ; i < tbl.rows.length; i++)
  {
    sumch=sumch+(+GetVl("sum"+i))
  }
  return sumch
}

function Spk()
{
 return "<m:out expr='$G(%ARG("SPK"))' />"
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

function ToPay()
{
 var a="<m:out expr='$J($$TOPAY^W4SPPY(+$G(%ARG("NOM"))),2,2)' />"
 return a 
}

function Comment()
{
 return GetVl("comment")
}

function Submit(spk)
{
  var itra=GetId("iditra")

  if ( itra !== null && itra !== undefined )
  {
    if ( GetNumHTML("iditra") < 0 ) 
    {
      <m:if expr='+$G(%ARG("UPDHB"))=0'>
        MsgA("PAIDTOOMUCH")
        return
      </m:if>

      if ( !confirm(Txt4Msg("PAIDTOOMUCH"))) return
    }
  }

  <m:if expr='+$G(%ARG("UPDHB"))'>
    return
  </m:if>

  if ( !SaveTmp('1') ) { return ; }

  SavePayment() 
}

function PrintCheck(nom)
{
 var data4print=PrintChk(nom)
 //alert("w4sppy.PrintCheck.data4print="+data4print) 

 if ( data4print == '<PUSTO>' ) data4print=""

 //alert("w4sppy.data4print="+data4print)
 if ( data4print !== "" )
 {
   var to="w4sppy.jsp?JB="+GetJB()+"&NOM="+nom+"&PRNCHK=1"
   self.location.replace(to)
   return true
 } 

 return false
}

function PrnChk(nom)
{
  var hrf=HrefWithoutFirst(self)
  hrf=HrefWithoutPrmS(hrf,"&PRNCHK")
  PutHrf("HRFSPPY",hrf)
  var to="w4pcchk.jsp?JB="+GetJB()+"&NOM="+nom
  self.location.replace(to)
}

function SavePayment()
{
 var prm="w4sppy.SavePayment;"+Nom()+";"+GetVl("first")+";"+GetVl("sugt")
 //alert("SavePayment:"+prm)
 var nom=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$PUT^W4SPPY(PRM)' varName='PRM' varValue='prm' />
 //alert("nom="+nom)

 if (isNaN(nom))
 {
   MsgA(nom);
   return false ;
 }

 var myhrf=self.location.href
 var prnhrf=parent.location.href

 if ( PrintCheck(nom) ) return

 if ( prnhrf.indexOf(".jsp") > -1 && prnhrf !== myhrf )
 {
   parent.location.reload()
   return
 }

 if ( BackHref("HRFPY") ) return

 Back()
}

function PrintChk(nom)
{ 
  var prm="w4sppy.PrintChk;"+nom
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) N A S A=$$PRINTCHK^W4SPPY(PRM) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
  a=Trim(a)
  if ( a=="<PUSTO>" ) a=""
  return a
}

function Print(spk,Nom,dop)
{
 if ( typeof (dop) == 'undefined' ) dop=""
 var to="w4sppy.jsp?JB="+GetJB()+"&SPK="+spk+"&NOM="+Nom+"&PRINT=1"+dop
 self.location.replace(to)
}

function CloseInvoices(Nom,dop)
{
  if ( typeof dop == 'undefined' ) dop=''
  self.location.replace("w4hbpy.jsp?JB="+GetJB()+"&SPK="+Spk()+"&NOMPY="+Nom+dop)
}

function Update(nom)
{
 if ( typeof nom == 'undefined' ) nom=0
 if ( isNaN(nom) ) return
 if ( +nom < 1) return

 <m:if expr='$D(@$$^W4GL("W4TSHL")@(+$G(%ARG("NOM")),"H"))>9'>
  self.location.replace("w4hbpy.jsp?JB="+GetJB()+"&NOMPY="+nom+"&FIRST=1")
  return
 </m:if>
 
 var to="w4sppy.jsp?JB="+GetJB()+"&NOM="+nom+"&EDIT=2"
 self.location.replace(to)
}

function AscHb2Tshl(nom)
{
 if ( typeof nom == 'undefined' ) nom=0
 if ( isNaN(nom) ) return
 if ( +nom < 1) return

 var hrf=HrefWithoutFirst(self)
 PutHrf("HRFPY",hrf)
 var to="w4hbpy.jsp?JB="+GetJB()+"&NOMPY="+nom+"&UPDHB=1&FIRST=1"

 self.location.replace(to)
 return
 
}

function Delete(nom)
{
 var sure=confirm(Txt4Msg("AREYOUSURE"))
 if (!sure) return;

 var prm="w4sppy.Delete;"+nom
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$DELETE^W4SPPY(PRM)' varName='PRM' varValue='prm' />
 if ( isNaN(a) )
  {
   MsgA(a); return;
  }
  
  MsgA("PAYMENTDELETED")
  //alert(2)
  Back()
}

function OnLoad()
{
 <m:if expr='$G(%ARG("SUGT"))'>
  var dopaym=GetId("DoPaym") 
  if ( dopaym !== null && dopaym !== undefined ) 
  {
    dopaym.style.visibility="hidden"
  }
 </m:if> 

 <m:if expr='+$D(@$$^W4GL("W4ACNT"))<10' >
  MsgA("DEFINEYOURACCOUNT")
  BackHref("HRFHBPY")
  return 
 </m:if>

 <m:if expr='+$G(%ARG("NOM"))=0 '>
  <m:if expr='+$G(%ARG("COLPM"))=0&(+$G(%ARG("MZ"))=0)'>
    VisBut("hidden")
  </m:if>
 </m:if>


 <m:if expr='$G(%ARG("PRNCHK"))' >
  var prnc=confirm(Txt4Msg("PRINTCHECKS?"))
  if (prnc)
  {
   PrnChk('<m:out expr='$G(%ARG("NOM"))' />')
   return
  }
 </m:if>

 <m:if expr='$G(%ARG("PRINT"))' >
 self.print() 
 setTimeout(function(){Back()},PRINTDELAY)
 </m:if>

 <m:if expr='$G(%ARG("ADV"))' >
  GetId("topay").focus()
 </m:if>
}

function OnUnload()
{
}

</script>
</head>

<body onLoad='OnLoad()' onMouseDown="ifrHide()" onKeyDown="ifrHide()" onUnload='OnUnload()' onKeyPress='OnKeyPress(event)' >

 <div align="center"
  <m:if expr='$G(%ARG("WIN"))="IFR"' >
   style="background-color:white"
  </m:if>
 >
  <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />" style="color:white">
     <span><m:out expr='$$H2U^%L1FRM($$MYNAME^W4KOTHSB)' /> : </span>

     <m:if expr='+$G(%ARG("ADV"))=0'>
      <m:out expr='$$^%W1DICT("PAYMENTS2SUPPLIERS")' />
     </m:if>

     <m:if expr='+$G(%ARG("ADV"))'>
      <m:out expr='$$^%W1DICT("PAYMENTS2SUPPLIERSINADVANCE")' />
     </m:if>
   </td>
   
  </tr>
  </table>

  <m:exec expr='D ^W4SPPY' />
  <br />
 </div>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































