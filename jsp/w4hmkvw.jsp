<html>
<!-- -------------------- w4hmkvw.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS' />

<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="w4procl.jsp" %>
<%@ include file="w4itcard.jsp" %>

<m:exec expr='D FORMAT^%W1JS,PARSE^%W1JS' />

function PrintAndBack()
{
 //alert("PrintAndBack")
 Print()
 setTimeout(function(){Back()},PRINTDELAY)
}

function Print()
{
 var prm='w4hmkvw.Print'
 var a=<m:serverExec expr='D KILL^%W1PRM("MKRYD") S %ARG("PRINT")=1 W 1' varName='PRM' varValue='prm' />
 var divbut=GetId("divbut")
 if ( divbut !== null && divbut !== undefined )
 {
  divbut.style.visibility="hidden"
 }

 var divsign=GetId("divsign")
 if ( divsign !== null && divsign !== undefined )
 {
  divsign.style.visibility="visible"
 }

 //GetId("TblInvcBd").rules="cols"

 <m:if expr='$$NOPCHBCD^W4PRM' >
 CompressCd("TblInvcBd")
 </m:if>

 ChangeFontSize(-2)
 self.print()
}

function CSRPrint(nmb)
{
 var prm="w4docvw.CSRPrint;"+nmb
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$CSRPRINT^W4DOCVW(PRM)' varName='PRM' varValue='prm' />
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

function Back()
{
  
   <m:if expr='$G(%ARG("WIN"))="IFR"' >
    parent.ifrHide("MUST")
    return
   </m:if>

  BackHref("HRFHB",self)
} 

function Delete()
{
 var sure=confirm(Txt4Msg("AREYOUSURE"))
 if (!sure) return;
 var prm="w4hmkvw.Delete;<m:out expr='$G(%ARG("NOM"))' />"
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$DELETE^W4LCBCR(PRM)' varName='PRM' varValue='prm' /> 
 //alert("a="+a)
  if ( isNaN(a) )
   {
    MsgA(a); return;
   }

   MsgA("DELETINGINVCRCPNUMBER",a)
   //alert(2)

   PrintHmk(a)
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
 </m:if>
}

</script>
</head>

<body onLoad='OnLoad()' >

 <div align="center"
  <m:if expr='$G(%ARG("WIN"))="IFR"' >
   style="background-color:white"
  </m:if>
 >

  <m:if expr='$$LOGO^W4KOTHSB=0&(+$$NOHD^W4PRM=0)' >
   <%@ include file="w4myhd.jsp" %>
  </m:if>

  <m:exec expr='D ^W4HMKVW' />
  <br />
 </div>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
 <iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































