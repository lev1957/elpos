<html>
<!-- -------------------- w4hbpy.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4HBPY")' />
</m:if>
<m:exec expr='D INIT^W4HBPY' />

<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="w4procl.jsp" %>

<m:exec expr='D FORMAT^%W1JS,PARSE^%W1JS' />

function SaveHrf()
{
 var hrf=HrefWithoutFirst(self)
 PutHrf("HRFIHB-S",hrf)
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

function Paid()
{
 return GetNumHTML("totalpaid")
}

function ToPay(i)
{
 var hb,chk,topay

 hb=GetHbNom(i)
 chk=GetId("chkbox"+hb )
 if ( chk.checked ) { topay=+GetNumHTML("itrahb"+hb)+(+GetNumHTML("paid"+hb)) }
 else { topay=0 }
 //alert("ToPay:hb="+hb+"  topay="+topay)
  
 if (isNaN(topay)) topay=0
 if ( topay == "" ) topay=0
 
 return topay
}

function SumToPay()
{
 var i,topay ;
 var tbl=TblInvoices()
 sum=0
 var tblrows=tbl.rows.length
 //alert("tblrows="+tblrows)
 for ( i=1 ; i<tblrows ; i++ )
 {
  topay=ToPay(i)
  sum=+sum+(+topay)
 }
 return sum
}

function ClickChkBox(el,NomHb)
{
  var topay=+SumToPay()
  GetId("totalpy").innerHTML=Fmt(topay,2)
  GetId("itrapy").innerHTML=Fmt(topay-Paid(),2)
  /*
  var prm="w4hbpy.ClickChkBox;"+NomHb+";"+GetVl(el.id)
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D SETHB^W4HBPY(PRM) W 1' varName='PRM' varValue='prm' />
  */
}

function Spk()
{
 return "<m:out expr='$G(%ARG("SPK"))' />"
}

function Back()
{
 <m:if expr='$G(%ARG("WIN"))="IFR"'>
  parent.ifrHide('MUST')
  return
 </m:if>

 BackHref("HRFPY")
}

function Print()
{
  GetId("divbut").style.visibility="hidden"
  self.print()
  setTimeout(function(){Back()},PRINTDELAY)
}

function Nom()
{
 return "<m:out expr='$G(%ARG("NOMPY"))' />"
}

function Payment()
{
  if ( +SumToPay() == 0 )
   {
    MsgA("SUM2PAYNOTVALID")
    return
   }

  var back=HrefWithoutFirst(self)

  <m:if expr='+$G(%ARG("UPDHB"))=0'>
  PutHrf("HRFHBPY",back)
  </m:if>

  var edit=""
  if ( +Nom() > 0 ) { edit=1 }

  <m:if expr='$G(%ARG("UPDHB"))'> 
   edit=0
  </m:if>

  var to="w4sppy.jsp?JB="+GetJB()+"&SPK="+Spk()+"&NOM="+Nom()+"&EDIT="+edit
  <m:if expr='+$D(@$$^W4GL("W4ACNT"))<10' >
   PutHrf("HRFB-S",to)
   var to="w4sp.jsp?JB="+GetJB()+"&SCR=W4ACNT&GLOB=W4ACNT&TMP=TMP&FIRST=1"
   self.location.replace(to)
   return
  </m:if>

  self.location.replace(to)
} 

function Submit(spk,nompy,print)
{
 if ( typeof print == "undefined" ) print='0'
 var tbl=TblInvoices()
 var i,str,topay,hb,chk;
 str=""
 for ( i=1; i< tbl.rows.length; i++ )
 {
  topay=+ToPay(i)
  hb=GetHbNom(i)
  chk=GetVl("chkbox"+hb)
 
  if ( topay !==0 && +chk !== 0)
   { str=str+GetHbNom(i)+"~"+topay+";" }
   
 }

 var prm="w4hbpy.Submit;"+spk+";"+nompy+";<m:out expr='$G(%ARG("DAT1"))' />;<m:out expr='$G(%ARG("DAT2"))' />;<m:out expr='+$G(%ARG("UPDHB"))' />;"+str
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$PUT^W4HBPY(PRM)' varName='PRM' varValue='prm' />

 if (isNaN(a))
 {
   MsgA(a);
   return ;
 }

 Payment()

}

function OnLoad()
{
}

</script>
</head>

<body onLoad='OnLoad()'>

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

  <m:exec expr='D ^W4HBPY($G(%ARG("SPK")),$G(%ARG("NOMPY")),$G(%ARG("SHOW")))' />
  <br />
 </div>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































