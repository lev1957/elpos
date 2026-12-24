<html>
<!-- -------------------- w4hsbyvw.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS' />

<style>
 td { color:black }
 th { color:white }
 #TblInvcBd.td { border:1px solid  black }
</style>

<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="w4procl.jsp" %>
<%@ include file="w4mail.jsp" %>

<m:exec expr='D FORMAT^%W1JS,LEN^%W1JS,PARSE^%W1JS S STRING=$G(%ARG("LKH"))' />

function PrintAndBack(csr)
{
 if ( typeof csr == 'undefined' ) csr='0' 
 Print(csr)
 setTimeout(function(){Back()},PRINTDELAY)
}

function DelMkr()
{
 var prm='w4hsbvw.DelMkr;<m:out expr='$G(%ARG("NOM"))' />'
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D KILL^%W1PRM("MKRYD") K @$$GLHBN^W4HSBYVW(PRM)@("MKR") W 1' varName='PRM' varValue='prm' />
}

function Print(csr)
{
 if ( typeof csr == 'undefined' ) csr='0'
 if ( csr == '1' ) PRINTDELAY = 1000
 var prm='w4hsbvw.Print;<m:out expr='$G(%ARG("NOM"))' />'
 var mkr=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM),MKR=+$$GET^%W1PRM("MKRYD") W MKR' varName='PRM' varValue='prm' />
 mkr=Trim(mkr)
 //alert("mkr="+mkr)

 HideElement("tblcopy")
 HideElement("divbut")
 HideElement("printmail")
 //HideElement("divmail")

 var divmail=GetId("divmail")
 if ( divmail !== null && divmail !== undefined )
 {
   divmail.style.visibility="hidden"
   GetId("trcmnt2mail").style.visibility="hidden"
 }
 
 ShowElement("divsign")

 <m:if expr='$$PRV^W4HSBYAD($G(%ARG("NOM")))' >
  HideElement("divcmnt")
 </m:if> 

 <m:if expr='$$^W4HBMAIL($G(%ARG("LKH")))'>
  if ( !isNaN(mkr) )
  {
   if ( +mkr > 0 )
   {
    var sndmail=confirm(Txt4Msg("SEND2MAIL?"))
    if ( sndmail)
    {
     var prm='<m:out expr='$G(%ARG("LKH"))'/>;<m:out expr='$G(%ARG("NOM"))' />;<m:out expr='$$GETP^%W1PRM("VD")' />'
     var a=SendInvoice2Mail(prm)
     //alert("a="+a)
     if ( a=='0' || a == 'Accepted0' || a.indexOf("successfully")>-1 )
     { 
      <m:if expr='+$$TABZ^W4PRM=0'>
      MsgI("INVOICESENDED2MAIL")
      Sleep(2)
      </m:if>
      DelMkr()
      PRINTDELAY=1000
      return
     }

     MsgA("SENDING MAIL ERROR "+a)
     csr='0'
    }  // -- sndmail
   } // -- mkr > 0
  } // -- !isNaN(mkr)
 </m:if> // --- HB2EMAIL

 DelMkr()
 if ( csr =='0' )
 {
   <%@ include file="w4nohd.jsp" %>

   ChangeFontSize(-1)
   var divacnt=GetId("divacnt")
   if ( divacnt !== null && divacnt !== undefined )
   {
    divacnt.style.display=""
   }

   self.print()
   ChangeFontSize(1)

   return
 }

 var prm="w4hsbyvw.Print;<m:out expr='$G(%ARG("NOM"))' />;"+mkr+";<m:out expr='$$CODDOC^W4HSBYAD' />"
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$PRINTCSR^W4HSBYVW(PRM)' varName='PRM' varValue='prm' />
 a=Trim(a)

 //alert("a="+a)
 if ( a !=='1' ) 
 {
  MsgA("PRINTERROR")
  return
 }
}

function DelIska(nom)
{
 if ( !confirm(Txt4Msg("AREYOUSUREWANTDELDEAL",nom)) ) return
 var prm="w4hsbyvw.DelIska;"+nom+"HI"
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$DELISKA^W4HSBYVW(PRM)' varName='PRM' varValue='prm' />
 parent.location.reload()
}

function ShowDeal()
{
 //alert("ShowDeal")
 var hi=GetVl("asc2deal")
 if ( hi =="" || hi == "0" ) return
 var lk='<m:out expr='$G(%ARG("LKH"))' />'
 //alert("hi="+hi+"  lk="+lk)
 ShowArmInvoice(hi+"HI",lk,"ifr")
}

function Asc2Deal(hb)
{
 var hi=GetVl("asc2deal")
 if ( hi == "" ) return
 var prm="w4hsbyvw.Asc2Deal;"+hb+";"+hi
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$HICHK^W4HSBYVW(PRM)' varName='PRM' varValue='prm' />
 a=Trim(a)
 if ( a !== "OK" )
 {
   var yes=confirm(Txt4Msg("INVOICESUMGREATTHANDEAL",a))
   if ( !yes ) return
 }

 var lk='<m:out expr='$G(%ARG("LKH"))' />'
 prm="w4hsbyvw.Asc2Deal;"+lk+";"+hb+";"+hi
 //alert("prm="+prm)
 a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SBMASC2DEAL^W4HSBYVW(PRM)' varName='PRM' varValue='prm' />
 self.location.reload()
}

function DelLink2Deal(hb,hi)
{
 if ( !confirm (Txt4Msg("AREYOUSUREWANT2DELLINK2DEAL",hi)) ) { self.location.reload(); return }
 var prm="w4hsbyvw.DelLink2Deal;"+hb
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SBMDELDEAL^W4HSBYVW(PRM)' varName='PRM' varValue='prm' />
 self.location.reload()
}

function Back()
{
   <m:if expr='$G(%ARG("WIN"))="IFR"' >
    parent.ifrHide("MUST")
    return
   </m:if>

   <m:if expr='$G(%ARG("OPNWND"))' >
    parent.close()
    return
   </m:if>

   <m:if expr='$$^W4NOBACK' >
    return
   </m:if>

   if ( BackHref("HRFHB") ) return

   var to="w4hsby"
   var prm="" 

   <m:if expr='$L($G(%ARG("BACK")))' >
    to="<m:out expr='%ARG("BACK")' />"
    prm="&"+ParseTxt(to,";",2,2)
    to=ParseTxt(to,";",1,1)
   </m:if>

   var to=to+".jsp?JB="+GetJB()+"&LKH=<m:out expr='$G(%ARG("LKH"))' />"+prm
   self.location.replace(to)
} 

function Pay(Nom,Cust,Sum)
{
 var to="w4lcbcr.jsp?JB="+GetJB()+"&LKH="+Cust+"&NOMHB="+Nom+"&SUMHB="+Sum+"&FIRST=1"
 to=to+"&WIN=<m:out expr='$G(%ARG("WIN"))' />"
 to=to+"&MYID=<m:out expr='$G(%ARG("MYID"))' />"

 self.location.replace(to)
}

function OnLoad()
{
 <m:if expr='$G(%ARG("PRINT"))' >
  <m:if expr='$G(%ARG("PRINT"))=1' >
   <m:if expr='$$GET^%W1PRM("MKRYD")&(+$G(@$$^W4PRM@("NOHBCOPY"))=0)' > //---
    var prm="w4hsbyvw.OnLoad"
    Print()
    <m:if expr='+$$HI^W4HSBYVW=0'>
     setTimeout(function(){self.location.reload()},PRINTDELAY)
    </m:if>
    return
   </m:if>
  </m:if>

  PrintAndBack()
  return
 </m:if>

 scrollTo(0,1000) 
}

</script>
</head>

<body onLoad='OnLoad()' onMouseDown='ifrHide("MUST")' >

 <div align="center"
 <m:if expr='$G(%ARG("WIN"))="IFR"' >
  style="background-color:white"
 </m:if>
 >
 
  <m:if expr='$$LOGO^W4KOTHSB=0&(+$$NOHD^W4PRM=0)' >
  <%@ include file="w4myhd.jsp" %>
  </m:if>

  <m:exec expr='D ^W4HSBYVW' />
  <br />
 </div>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
 <iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































