<html>
<!-- -------------------- wlmrep.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG I $G(%ARG("FIRST")) D KILL^%W1PRM("DLMCUR")' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("WLMREP")' />
</m:if>
<m:exec expr='D ^W3CSS' />

<head>
<script>
<%@ include file="w1proc.jsp" %>
<%@ include file="w4procl.jsp" %>

function SaveBack(hrf)
{
 PutHrf("HRFLM-S",hrf)
} 

function ShowDoc(to)
{
 //self.location.replace(to)
 ShowIfr("ifr",to) 
}

function OnClickTr(nomd) 
{
 //alert("trid="+trid)
 var prm="wlmrep.OnclickTr-c;"+nomd
 var c=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("DLMCUR",PRM) W 1' varName='PRM' varValue='prm' />
 
 var hrf=HrefWithoutFirst(self)
 //alert("sugd="+sugd)
 prm="wlmrep.OnclickTr;"+escape(hrf)

 SaveScrollY(self,"SCRY")

  PutHrf("HRF-S",hrf)
  var to="w4ordvw.jsp?JB="+GetJB()+"&ORD="+nomd+"&FIRST=1"
  ShowDoc(to)
}

function Print()
{
 GetId("divbut").style.visibility="hidden"
 ChangeFontSize(-1)
 self.print()

 setTimeout(function(){Back()},PRINTDELAY)
}

function CSRPrint()
{
 MsgI("PRINTOK")
 var prm="w4dlkp.CSRPrint"
 var a=<m:serverExec expr='D PCCSR^WLMREP W 1' varName='PRM' varValue='prm' />
 setTimeout(function(){Back()},PRINTDELAY)
}

function Back()
{
 <m:if expr='$G(%ARG("WIN"))="IFR"'>
  parent.ifrHide("MUST","ifr")
  return
 </m:if>

 if ( BackHref("REPBACK") ) return ;
}

function OnLoad()
{
 <m:if expr='+$G(%ARG("SHOW"))=.5'>
  CompReport("WLMREP")
 </m:if>

 SetScrollY("SCRY")
}

</script>
</head>
<body onLoad="OnLoad()" onMouseDown="ifrHide('MUST','ifr')" >

 <m:if expr='$G(%ARG("SHOW"))=.5' >

  <m:exec expr='D PUT^%W1PRM("WLMREP",0) J FRM^WLMREP(JB,$G(%ARG("MEDAT")),$G(%ARG("ADDAT")),$G(%ARG("MELKH")),$G(%ARG("ADLKH")))' />

  <div align="center">
   <input type="text" id="work" size="<m:out expr='$$^W4WORKSZ' />">
  </div>
 </m:if>

 <m:if expr='$G(%ARG("SHOW"))=1' >
 <div align="center">
  <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">

     <span style="color:white"><m:out expr='$$H2U^%L1FRM($$^W3MSDG($$GET^%W1PRM("MSD")))' /> : </span>
     <m:out expr='$$^%W1DICT("CLUBCUSTOMSREPORT")' />

   </td>
  </tr>
  </table>
 </div>

 <m:exec expr='D ^WLMREP' />

 </m:if>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
 <iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

</body>
</m:session>
</html>

