<html>
<!-- -------------------- wlmrepnet.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG I $G(%ARG("FIRST")) D KILL^%W1PRM("DLMCUR")' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("WLMREPNT")' />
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

function OnClickTr(msd,nomd,el) 
{
 if ( typeof nomd == "undefined" ) return
 if ( typeof msd == "undefined" ) return

 if (el) CurrentBorder(el)

 //alert("trid="+trid)
 var prm="wlmrepnet.OnclickTr-c;"+nomd
 var c=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("DLMCUR",PRM) W 1' varName='PRM' varValue='prm' />
 
 var hrf=HrefWithoutFirst(self)
 //alert("sugd="+sugd)
 prm="wlmrep.OnclickTr;"+escape(hrf)

 SaveScrollY(self,"SCRY")

  PutHrf("HRF-S",hrf)
  var prm="wlmrepnet.OnclickTr-s;"+msd
  var site=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SITE^W3R(PRM)' varName='PRM' varValue='prm' />
  //console.log("site="+site)
  var len=site.length
  if ( site.substr(len,1) !== "/" ) site=site+"/" 
  var to=site+"w4ordvw.jsp?JB="+GetJB()+"&ORD="+nomd+"&VIEW=2&OPNWND=1&FIRST=1"

  OpenWindow(to)
}

function Print()
{
 GetId("divbut").style.visibility="hidden"
 ChangeFontSize(-1)
 self.print()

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
  CompReport("WLMREPNT")
 </m:if>

 SetScrollY("SCRY")
}

</script>
</head>
<body onLoad="OnLoad()" onMouseDown="ifrHide('MUST','ifr')" >

 <m:if expr='$G(%ARG("SHOW"))=.5' >

  <m:exec expr='D PUT^%W1PRM("WLMREPNT",0) J FRM^WLMREPNT(JB,+$G(%ARG("MSDR")),$G(%ARG("MEDAT")),$G(%ARG("ADDAT")),$G(%ARG("MELKH")),$G(%ARG("ADLKH")))' />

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

 <m:exec expr='D ^WLMREPNT' />

 </m:if>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
 <iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

</body>
</m:session>
</html>

