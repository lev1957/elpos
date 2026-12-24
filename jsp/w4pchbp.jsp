<html>
<!-- -------------------- w4pchbp.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W4CSS' />

<script type="text/javascript" >

<%@ include file="w1proc.jsp" %>
<%@ include file="w4mail.jsp" %>

<m:exec expr='D FORMAT^%W1JS,PARSE^%W1JS' />

function PrintAndBack()
{
 //alert("PrintAndBack")
 Print()
 setTimeout(function(){Back()},PRINTDELAY)
}

function Print()
{
 var prm='w4pchbp.Print'
 var divbut=GetId("divbut")
 if ( divbut !== null && divbut !== undefined )
 {
  divbut.innerHTML="" 
  //divbut.style.visibility="hidden"
 }

 //GetId("TblOrdVw").rules="cols"
 var myhd=GetId("myhd")
 if ( myhd !== null && myhd !== undefined )
 {
  myhd.style.backgroundColor="white"
  myhd.style.color="black"
 }

 <%@ include file="w4nohd.jsp" %>

 ChangeFontSize(-2)
 self.print()
}

function CSRPrintInvc(nmb)
{
 var prm="w4pchbp.CSRPrint;"+nmb
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D ^W4PCHB(PRM,0) W "OK"' varName='PRM' varValue='prm' />
 a=Trim(a)
 if ( a !== "OK" )
 {
  MsgIfr(self,"ifrmsg",a,"","","","","",300)
 }
 else
 {
  MsgIfr(self,"ifrmsg","DOCPRINTED","","","","","",300)
 }
 setTimeout(function(){Back()},PRINTDELAY)
}

function PrintDlv(ord)
{
  var hrf=self.location.href
  PutHrf("HRFHB",hrf)
  hrf=HrefWithoutPrmS(hrf,"&TM")
  hrf=hrf+"&TM=1&PRINT=1"
  self.location.replace(hrf)
} 

function CSRPrintDlv(ord)
{
 var prm="w4Pordvwfn.PrintDlvDocCopy;"+ord
 var a=<m:serverExec expr='N HZM,NOPRICE S HZM=+$$^W4PRMSRV(PRM) S NOPRICE=$$NOMHTM^W4PRM D PUT^%W1PRM("NOMHTM",NOPRICE) D PRINTDLVDOC^W4DLVORD(HZM) D KILL^%W1PRM("NOMHTM") W 1' varName='PRM' varValue='prm' />
 if ( a < 1 )
  { MsgI("DLVDOCNOTPRINTED") } 
 if ( a== 1 )
  { MsgI("DLVDOCPRINTED") } 
} 

function Show(conc)
{
  if ( typeof conc == 'undefined' ) conc='0'
  var hrf=HrefWithoutFirst(self)
  hrf=HrefWithoutPrmS(hrf,"&COMPRADD")
  hrf=hrf+"&COMPRADD="+conc
  //alert("hrf="+hrf)
  self.location.replace(hrf)
}

function ShowCodes(nocd)
{
  var hrf=HrefWithoutFirst(self)
  hrf=HrefWithoutPrmS(hrf,"&NOCD")
  hrf=hrf+"&NOCD="+nocd
  //alert("hrf="+hrf)
  self.location.replace(hrf)
} 

function PriceTax(colel)
{
  if ( typeof colel == 'undefined' ) colel='0'
  var hrf=HrefWithoutFirst(self)
  hrf=HrefWithoutPrmS(hrf,"&LMAM")
  hrf=hrf+"&LMAM="+colel
  //alert("hrf="+hrf)
  self.location.replace(hrf)
}

function ShowPrices(noprice)
{
  var hrf=HrefWithoutFirst(self)
  hrf=HrefWithoutPrmS(hrf,"&NOPRC")
  hrf=hrf+"&NOPRC="+noprice
  //alert("hrf="+hrf)
  self.location.replace(hrf)
} 

function ShowPic(showpic)
{
  var hrf=HrefWithoutFirst(self)
  hrf=HrefWithoutPrmS(hrf,"&SHOWPIC")
  hrf=hrf+"&SHOWPIC="+showpic
  //alert("hrf="+hrf)
  self.location.replace(hrf)
} 

function ItemsDescr()
{
  var hrf=HrefWithoutFirst(self)
  hrf=HrefWithoutPrmS(hrf,"&DESCR")
  hrf=hrf+"&DESCR="+GetVl("descr")
  //alert("hrf="+hrf)
  self.location.replace(hrf)
}

function NoComments()
{
  var hrf=HrefWithoutFirst(self)
  hrf=HrefWithoutPrmS(hrf,"&NOCMNT")
  hrf=hrf+"&NOCMNT="+GetVl("nocmnt")
  //alert("hrf="+hrf)
  self.location.replace(hrf)
}

function SaveCommDat()
{
 var dt=GetVl("datcomm")
 var tm=GetVl("timecomm")
 var prm="w4pchbp.SaveCommDate;"+dt+";"+tm
 //alert("SaveCommDat.prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$PUTCOMM^W4PCHBP(PRM)' varName='PRM' varValue='prm' />
}

function Back()
{
   <m:if expr='$G(%ARG("NOBACK"))'>
    var hrf=self.location.href
    hrf=HrefWithoutPrmS(hrf,"&PRINT")
    self.location.replace(hrf)
    return 
   </m:if>

   <m:if expr='$G(%ARG("WIN"))="IFR"' >
    parent.ifrHide("MUST","ifrmsg")
    return
   </m:if>

   <m:if expr='$G(%ARG("WIN"))="OPEN"' >
    self.close()
    return
   </m:if>

   var hrf=self.location.href
   var phrf=parent.location.href

   if ( phrf !== null && phrf !== undefined && phrf !== "" )
   {
    if ( phrf.indexOf("w4dlvord.jsp") > -1 )
     {
       parent.location.reload()
       return
     }
   }

   BackHref("HRFHB",self)
} 

function ChangeOrder()
{
 var to="w4ordvw.jsp?JB="+GetJB()+"&ORD=<m:out expr='$G(%ARG("ORD"))' />&FIRST=1"
 self.location.replace(to)
}

function SubmitCredit(ord)
{
  var who=prompt(Txt4Msg("WHOPERMIT"))
  if ( who == "" ) return

  var prm="w4pchbp.SubmitCredit;"+ord+";"+ClrRkv(who)+";1"
  a=<m:serverExec expr='N WHO S PRM=$$^W4PRMSRV(PRM) S WHO=$P(PRM,";",2),CRED=$P(PRM,";",3),PRM=$P(PRM,";") D PUT^%W1PRM("SAVEORD",PRM) W $$^W4HMH2HZ(PRM,WHO,CRED)' varName='PRM' varValue='prm' />
  a=Trim(a)

  if ( a == '1' ) 
  { 
   var to="w4ordvw.jsp?JB="+GetJB()+"&ORD="+ord+"&FIRST=1"
   self.location.replace(to)
   return
  }

  MsgI(a)
}
 
function Back2Order()
{
 setCookie("DLVEDIT"+GetJB(),'1',1)

 var to="w4menu.jsp?JB="+GetJB()+"&ORD=<m:out expr='$G(%ARG("ORD"))' />&FIRST=1"

 <m:if expr='$$^W4HZMH(+$$GETP^%W1PRM("HZM"))'>
  to=to+"&HZMH=1"
 </m:if>

 parent.location.replace(to)
}

function OnLoad()
{
 //alert("OnLoad")
 <m:if expr='$G(%ARG("PRINT"))' >
  <m:if expr='$$GET^%W1PRM("MKRYD")' >
   Print()
   setTimeout(function(){self.location.reload()},PRINTDELAY)
   return
  </m:if>

  Print()

  setTimeout(function(){Back()},PRINTDELAY)
  return
 </m:if>

 var Email=GetVl("Email")

 <m:if expr='$L($G(%ARG("NEWMAIL")))' >
  GetId("Email").focus()
 </m:if>
}

</script>
</head>

<body onLoad='OnLoad()' >

 <div align="center">
 <m:if expr='$$LOGO^W4KOTHSB=0'>
  <table id="myhd" class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(20)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">
     <m:out expr='$$H2U^%L1FRM($$MYNAME^W4KOTHSB)' />
   </td>
  </tr>
  </table>
 </m:if>

 <m:exec expr='D ^W4PCHBP($G(%ARG("ORD")),0)' />

  <br />
 </div>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
 <iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































