<html>
<!-- -------------------- w4lhbvw.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D INIT^W4LHBVW' />

<style>
td {
<m:if expr='$$^%W1DIR="LTR"'>
 padding-left:5px
</m:if>

<m:if expr='$$^%W1DIR="RTL"'>
 padding-right:5px
</m:if>
}
</style>

<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="w4procl.jsp" %>
<%@ include file="w4mail.jsp" %>

<m:exec expr='D FORMAT^%W1JS,PARSE^%W1JS' />

var delay
var DLY=12000
var DLY1=3000

function PrintAndBack(pr)
{
 //alert("PrintAndBack")
 if ( typeof pr =='undefined' ) pr='1'

 if ( pr !== '1' )
 {
  Print(pr)
  setTimeout(function(){Back()},PRINTDELAY)
  return
 }

 var hrf=self.location.href
 hrf=HrefWithoutPrmS(hrf,"&PRINT")
 hrf=HrefWithoutPrmS(hrf,"&ORDLIST")
 hrf=HrefWithoutPrmS(hrf,"&ORDCONT")
 hrf=hrf+"&PRINT=1&ORDLIST="+GetVl("ordlist")+"&ORDCONT="+GetVl("ordcont")
 self.location.replace(hrf)
}

function Printer()
{
 return "<m:out expr='$G(%ARG("PRINT"))' />"
}

function DelMakor()
{
 var prm='w4lhbvw.Print;<m:out expr='$G(%ARG("LKH"))' />;<m:out expr='$G(%ARG("NOM"))' />'
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D KILL^%W1PRM("MKRYD") N LKH,NUMBER S LKH=$P(PRM,";"),NUMBER=$P(PRM,";",2) D GLHB^W4LHBNEW K:$L(LKH) @GLHB@(NUMBER,"MKR") W 1' varName='PRM' varValue='prm' />
}

function Print(pr)
{
 if ( typeof pr =='undefined' ) pr='1'

 if ( pr == '0' ) { GetId("page2").innerHTML="&nbsp;" }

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

 if ( pr == 'E' )
 {
  var prm='<m:out expr='$G(%ARG("LKH"))'/>;<m:out expr='$G(%ARG("NOM"))' />;<m:out expr='$$GETP^%W1PRM("VD")' />'
  
  var a=SendInvoice2Mail(prm)

  if ( a=='0' || a == 'Accepted0'|| a.indexOf("successfully") > -1 ) // --- OK
  {
   DelMakor()

  <m:if expr='+$$TABZ^W4PRM=0'>
   MsgI("INVOICESENDED2MAIL")
   Sleep(2)
  </m:if>
   return
  }

  MsgA("SENDING MAIL ERROR "+a)
  pr='1'
  delay=3000
 }

 DelMakor()

 if ( Printer() == '2' )
 { 
  PrintCSR()
  return
 }

 if ( pr == '3' )
 {
  PrintCSR()
  return
 }

 <%@ include file="w4nohd.jsp" %>

 //alert("Print2Big")
 var divacnt=GetId("divacnt")
 if ( divacnt !== null && divacnt !== undefined )
 { 
  divacnt.style.display=""
 }
 ChangeFontSize(-2)

 self.print()
 ChangeFontSize(2)
}


function PrintCSR()
{
 PRINTDELAY=1000
 var prm="w4lhbvw.PrintCSR;<m:out expr='$G(%ARG("NOM"))' />;"+GetVl("ordlist")+";"+GetVl("ordcont")
 //alert("PrintCSR: prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$^W4PCLHB(PRM)' varName='PRM' varValue='prm' />
 a = Trim(a) 
 //alert("PrintCSR: a="+a)
 if ( a=="OK" )
 {
  MsgA("PRINTOK")
 }
 else
 {
  MsgA("PRINTERROR")
 }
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

  var prm='w4lhbvw.Back'
  var hrf=<m:serverExec expr='W $$GET^%W1PRM("HRFHB") D KILL^%W1PRM("HRFHB")' varName='PRM' varValue='prm' />
  hrf=unescape(hrf)
  if (hrf.indexOf("UNDEF") == -1 && hrf !== '')
   {
    parent.location.href=hrf;
    return;
   } 

   var to="w4lhb"
   var prm=""

   <m:if expr='$L($G(%ARG("BACK")))' >
    to="<m:out expr='%ARG("BACK")' />"
    prm="&"+ParseTxt(to,";",2,2)
    if ( prm=="&" ) prm=""
    to=ParseTxt(to,";",1,1)
   </m:if>

   var to=to+".jsp?JB="+GetJB()+"&LKH=<m:out expr='$G(%ARG("LKH"))' />"+prm
   //alert("w4lhbvw.Back: to="+to) 
   self.location.replace(to)
} 

function NextInvoice()
{
   var prm="w4lhbvw.NextInvoice;<m:out expr='$G(%ARG("LKH"))' />;<m:out expr='$G(%ARG("DAT"))' />;<m:out expr='$G(%ARG("GROUP"))' />"
   //alert("w4lhbvw.NextInvoice.prm="+prm) 
   var nextcust=<m:serverExec expr='N CUST,A S CUST=$$^W4PRMSRV(PRM) S A=$$GETNEXT^W4LHBG(CUST) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' /> 
   nextcust=Trim(nextcust)
   if ( nextcust == '<PUSTO>' ) nextcust=""

   //alert("w4lhbvw.NextInvoice.nextcust="+nextcust) 

   nextcust=nextcust.replace(/ /g,"")
   var qnord=0

   if ( nextcust.indexOf(";") > -1 )
   {
    qnord=ParseTxt(nextcust,";",2,2)
    nextcust=ParseTxt(nextcust,";",1,1)
   }

   if ( nextcust !=='' && nextcust !==' ')
    {
     var hrf="w4lhbnew.jsp?JB="+GetJB()+"&LKH="+nextcust+"&DAT=<m:out expr='$G(%ARG("DAT"))' />&GROUP=<m:out expr='$G(%ARG("GROUP"))' />&PRINT="+Printer()
     var cmd="self.location.replace('"+hrf+"')"

     //alert("cmd="+cmd+"  qnord=" + qnord) 

     if ( Printer() == '1' )
     {
      delay=DLY1
     }

     if ( Printer() == '2' )
     {
      delay=1000
     }

     //alert("NextInvoice.qnord="+qnord+"  delay="+delay)
     setTimeout(cmd,delay)
     return
    } 

     
    var cmd="self.location.replace('w4lhbg.jsp?JB="+GetJB()+"')"

    <m:if expr='$G(%ARG("GROUP"))=1.5'> //-- hesbonit al col azmana
     cmd="Back()"
    </m:if>

    //alert("w4lhbvw.NextInvoice.cmd="+cmd+" GROUP=<m:out expr='$G(%ARG("GROUP"))' />")

    if ( Printer() == '1' ) // -- BIG PRINTER
    {
     setTimeout(cmd,DLY1)
    }

    return
}

function NextCopy()
{
   var prm="w4lhbvw.NextCopy;<m:out expr='$G(%ARG("NOM"))' />"
   var nextNom=<m:serverExec expr='N NOM S NOM=$$^W4PRMSRV(PRM) W $$GETNEXTC^W4LHBG(NOM)' varName='PRM' varValue='prm' /> 
   nextNom=Trim(nextNom)
   //alert("NextCopy.nextNom="+nextNom)
   nextNom=nextNom.replace(/ /g,"")
   var qnord=ParseTxt(nextNom,";",4,4)
   var nextCust=ParseTxt(nextNom,";",2,2)
   nextNom=ParseTxt(nextNom,";",1,1)
   //alert("nextNom1="+nextNom) 

   delay=1000
   if ( nextNom !=='' && nextNom !==' ')
    {
     var hrf="w4lhbvw.jsp?JB="+GetJB()+"&NOM="+nextNom+"&LKH="+nextCust+"&GROUP=2&PRINT="+Printer()
     var cmd="self.location.replace('"+hrf+"')"
     //alert("cmd="+cmd+"  qnord="+qnord) 
     if ( Printer() == '1' )
     {
      delay=DLY1
     }
     setTimeout(cmd,delay)
     return
    } 

    if ( Printer() == '1' )
    {
     delay=DLY1
    }

    var cmd="self.location.replace('w4lhbg.jsp?JB="+GetJB()+"')"
    //alert("cmd="+cmd)
    setTimeout(cmd,delay)
    return
}

function GetQnOrd()
{
 var prm="w4lhbvw.GetOrds;<m:out expr='$G(%ARG("LKH"))' />;<m:out expr='$G(%ARG("NOM"))' />"
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$QNHBORDP^W4LHBNEW(PRM)' varName='PRM' varValue='prm' />
 a=Trim(a)
 //alert("GetQnOrd.a="+a)
 return a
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
 if ( Printer() == '1' ) // --- le madpeset gdola
  {
  delay=PRINTDELAY+(+GetQnOrd())
  //alert("w4lhbvw.OnLoad.delay="+delay)

  <m:if expr='$$GETP^%W1PRM("MKRYD")' > //--- makor
   var prm="w4lhbvw.OnLoad"
   var pr='1'

   <m:if expr='$$^W4HBMAIL($G(%ARG("LKH")))'>
    var sndmail=true

    <m:if expr='+$G(%ARG("GROUP"))=0'>
     sndmail=confirm(Txt4Msg("SEND2MAIL?"))
    </m:if> 

    if ( sndmail)
    {
     pr='E'
     delay=100
    }
   </m:if> //  -- HB2EMAIL

   Print(pr)

   //alert("delay="+delay)
   <m:if expr='+$G(@$$^W4PRM@("NOHBCOPY"))=0' >
    setTimeout(function(){self.location.reload()},delay)
    return
   </m:if>

   <m:if expr='+$G(%ARG("GROUP"))=0' > //---- new invoice
    Back()
    return
   </m:if>

  </m:if> // -- MKRYD

  Print()

  <m:if expr='$G(%ARG("GROUP"))&($G(%ARG("GROUP"))<2)' > //---- new invoice
    NextInvoice()
    return
  </m:if>

  <m:if expr='$G(%ARG("GROUP"))=2' > //---- copy only
    NextCopy()
    return
  </m:if>

  setTimeout(function(){Back()},delay)
  return
 }

 if ( Printer() == '2' ) // --- le madpeset kupa
 {
  setTimeout(function(){Back()},1000)
 }

 self.scrollTo(0,140)
}

</script>
</head>

<body onLoad='OnLoad()' >

 <div align="center"
  <m:if expr='$G(%ARG("WIN"))="IFR"' >
   style="background-color:white"
  </m:if>
 >
  <%@ include file="w4myhd.jsp" %>

  <m:exec expr='D ^W4LHBVW' />
  <br />
 </div>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
 <iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

</m:session>
</body>
</html>


















































































































































































