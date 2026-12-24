<html>
<!-- -------------------- w4cbhb.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' />
<m:if expr="'$G(JB)" >
 <m:setSessionId expr='$$^%W1SsID("W4CBHB")' />
</m:if>
<m:exec expr='D ^W3CSS' />
<m:exec expr='S EEFROM="W4CBHB" I +$G(MSD)=0 S MSD=$$GET^%W1PRM("MSD")' /> 
<m:exec expr='S EEFROM="W4CBHB" I $G(%ARG("MSD")) D PUT^%W1PRM("MSD",%ARG("MSD"))' /> 

<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="w4procl.jsp" %>

<m:exec expr='D FORMAT^%W1JS,PARSE^%W1JS' />

function SaveHrf()
{
 var hrf=HrefWithoutFirst(self)
 PutHrf("HRFHB",hrf)
}

function SumCb()
{
 return GetId("totalcb").innerHTML
}

function TblInvoices()
{
 return GetId("listinvoices")
}

function GetHbNom(nomst)
{
  var hb
  var tbl=TblInvoices()
  if ( isNaN(nomst)) return ""
  if ( nomst <1 || nomst > ( tbl.rows.length -1) ) { return "" }
  hb=tbl.rows[nomst].cells[0].innerHTML;
  hb=hb.replace(/\&nbsp;/gi,"")
  return hb
}

function PaidHb(nomst)
{
  var hb,paid;
  hb=GetHbNom(nomst)
  paid=0
  paidel=GetId("paid"+hb)
  if ( paidel == null || paidel == undefined ) paid=0
  else { paid=paidel.innerHTML }
  if ( isNaN(paid) ) paid=0;
  return paid
}

function SumPaid()
{
 var i,hb;
 var tbl=TblInvoices()
 var prm="w4cbhb.SumPaid;<m:out expr='+$G(%ARG("NOMCB"))' />"
 var sum=<m:serverExec expr='N NOM S NOM=$$^W4PRMSRV(PRM) W +$$SUMPAID^W4LCBCR(NOM)' varName='PRM' varValue='prm' />
 var tblrows=tbl.rows.length
 //alert("tblrows="+tblrows)
 for ( i=1 ; i<tblrows ; i++ )
 {
  paid=PaidHb(i)
  sum=+sum+(+paid)
 }
 return sum
}

function ClickChkBox(el,NomHb)
{
 var rzn 
 var sumcb=SumCb()
 var sumpaid=SumPaid()
 var itracb=0;
 var itrahb=0
 var paidhb=0

 var elitracb=GetId("itracb")
 var elitrahb=GetId("itrahb"+NomHb)
 var elpaidhb=GetId("paid"+NomHb)

 if ( elitracb !== null && elitracb !== undefined )
  {
   itracb=+GetId("itracb").innerHTML
   if ( isNaN(itracb) ) itracb=0
   itrahb=+GetId("itrahb"+NomHb).innerHTML
   if ( isNaN(itrahb) ) itrahb=0
   paidhb=+GetId("paid"+NomHb).innerHTML
   if ( isNaN(paidhb) ) paidhb=0
  }

 //alert("sumcb="+sumcb+" sumpaid="+sumpaid+" itracb="+itracb+" itrahb="+itrahb+" paidhb="+paidhb) 

 if (el.checked) 
  {
    if (sumcb-sumpaid < +itrahb ) { rzn=+sumcb-sumpaid }
    else { rzn=+itrahb }    

    //alert("rzn="+rzn)
    if (+rzn == 0 )  { el.checked=false ; return }

    GetId("paid"+NomHb).innerHTML=Format(rzn,2)
    //alert("rzn="+rzn) 
    GetId("itrahb"+NomHb).innerHTML=Format(itrahb-rzn,2)
    GetId("totalpaid").innerHTML=Format(sumpaid+rzn,2)
    GetId("itracb").innerHTML=Format(sumcb-sumpaid-rzn,2)
    return
  }

 if (!el.checked) 
  {
    rzn=paidhb
    //alert("rzn="+rzn)
    GetId("paid"+NomHb).innerHTML=Format(0,2)
    GetId("itrahb"+NomHb).innerHTML=Format(itrahb+rzn,2)
    GetId("totalpaid").innerHTML=Format(sumpaid-rzn,2)
    GetId("itracb").innerHTML=Format(itracb+rzn,2)
    return
  }
}

function Cust()
{
 return "<m:out expr='$G(%ARG("LKH"))' />"
}

function Print()
{
  GetId("divbut").style.visibility="hidden"
  self.print()
  setTimeout("Back()",3000)
}

function Back()
{
  <m:if expr='$$GET^%W1PRM("MKRYD")=($G(%ARG("NOMCB"))_"CB")'>
   self.location.replace("w4lcbcr.jsp?JB="+GetJB()+"&LKH="+Cust()+"&NOM=<m:out expr='$G(%ARG("NOMCB"))' />&PRINT=1")
   return 
  </m:if>

  if ( BackHref("HRFCBHB") ) return

  self.location.replace("w4lcbcr.jsp?JB="+GetJB()+"&LKH="+Cust()+"&NOM=<m:out expr='$G(%ARG("NOMCB"))' />")
} 

function Submit(cust,nomcb,print)
{
 var sumpaid=+SumPaid()
 var sumcb=+SumCb()

 //alert ("sumpaid="+sumpaid+" sumcb="+sumcb)
 if ( sumpaid < sumcb )
  {
    if ( !confirm (Txt4Msg("RECEIPTSUMNOTEQINVOICESPAYMENTS",Format(sumcb,2)+";"+Format(sumpaid,2)))) { return }
  }

 if ( typeof print == "undefined" ) print='0'
 var tbl=TblInvoices()
 var i,str,paid,hb;
 str=""
 for ( i=1; i< tbl.rows.length; i++ )
 {
  paid=+PaidHb(i)
  if ( paid !==0 )
   { str=str+GetHbNom(i)+"~"+paid+";" }
   
 }
 var prm="w4cbhb.Submit;"+cust+";"+nomcb+";"+str
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$PUT^W4CBHB(PRM)' varName='PRM' varValue='prm' />

 if (isNaN(a))
 {
   MsgA(a);
   return ;
 }

 if ( print == '1' ) 
  {
    var csrprint=getCookie("CSRcvPrint"+GetJB())
    if ( csrprint !== null && csrprint !== undefined )
    {
      setCookie("CSRcvPrint"+GetJB(),0,0)
      if ( csrprint =='1' )
      {
       var prm="w4cbhb;"+nomcb
       var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$CSRPRINT^W4LCBCR(PRM) D KILL^%W1PRM("MKRYD")' varName='PRM' varValue='prm' />

       MsgIfr(self,"ifrmsg","RCPPRINTED","","","","","",300)
       Sleep(2)
       if ( BackHref("HRFCB") ) return
       return
      }
    }

    /*
    GetId("divbut").style.visibility = "hidden"
    self.print()
    */
  }
  
  setTimeout("Back()",2000)
}

function OnLoad()
{
}

</script>
</head>

<body onLoad='OnLoad()' ">

 <div align="center">
  <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">

     <span style="color:white"><m:out expr='$$H2U^%L1FRM($$^W3MSDG($$GET^%W1PRM("MSD")))' /> : 
     <m:out expr='$$^%W1DICT("INVOICESCLOSING")' />
     </span>
   </td>
  </tr>
  </table>

  <m:exec expr='D ^W4CBHB($G(%ARG("LKH")),$G(%ARG("NOMCB")),$G(%ARG("SHOW")))' />
  <br />
 </div>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
 <iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































