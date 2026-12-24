<html>
<!-- -------------------- wlmshow.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS' />

<script>
<%@ include file="w1proc.jsp" %>
<%@ include file="wlmproc.jsp" %>

function Submit(proc)
{
 if (proc == "1")// -- History
 {
   var hrf=self.location.href
   hrf=HrefWithoutPrmS(hrf,"&HD")
   hrf=hrf+"&HD=CUSTHIST"
   hrf=hrf+"&MEDAT="+GetVl("MEDAT:D")
   self.location.replace(hrf)
   return
 }

 //alert("proc="+proc)
 eval("parent."+proc)
}

function OnKeyPress(ev)
{
 var cd=ev.keyCode
 if (!cd) cd=ev.which
 if ( EnterPressed(cd) ) { Back() ; return }
}

function PrintStatus(FUNC)
{
  if ( typeof FUNC == 'undefined' ) FUNC=''

  var prm="wlmshow.PrintStatus;"+FUNC
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PCTL^WLMSTAT($$HDFUNC^WLMSTAT(PRM)_"!") W 1' varName='PRM' varValue='prm' />
  MsgI("DONE")
}

function Deact()
{
  var prm="wlmshow.Deact"
  var a=<m:serverExec expr='W $$CNCCARD^WLMSHOW' varName='PRM' varValue='prm' />
  //console.log("Deact.a="+a)
  var hrf=self.location.href
  self.location.replace(hrf)
}

function Act()
{
  var prm="wlmshow.Deact"
  var a=<m:serverExec expr='W $$ACTCARD^WLMSHOW' varName='PRM' varValue='prm' />
  //console.log("Act.a="+a)
  var hrf=self.location.href
  self.location.replace(hrf)
}

function OnClickTr(nomd) 
{
 //alert("trid="+trid)
 var prm="wlmshow.OnclickTr-c;"+nomd
 var c=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("DLMCUR",PRM) W 1' varName='PRM' varValue='prm' />
 
 var hrf=HrefWithoutFirst(self)
 //alert("sugd="+sugd)
 prm="wlmshow.OnclickTr;"+escape(hrf)

 SaveScrollY(self,"SCRY")

  PutHrf("HRF-S",hrf)
  var to="w4ordvw.jsp?JB="+GetJB()+"&ORD="+nomd+"&VIEW=2&FIRST=1"
  OpenWindow(to)
} 
 
function SetLk2Ord()
{
 var prm="wlmshow.SetLk2Ord"
 var a=<m:serverExec expr='W $$SBMID^WLMCARD' varName='PRM' varValue='prm' />

 if ( a !=="1" )
 {
  MsgA(a)
 }

 BackHref("HRFHZ",parent)
 
}

function Back()
{
 <m:if expr='$$^WLMPARAM("ORD")' >
  if ( BackHref("HRFHZ",parent) ) return
  return
 </m:if>

 BackHref("HRFLM",parent)
}

function ToShow(opt)
{
  var divhist=GetId("divhist")
  var divbtn=GetId("divbtn")
  if ( divhist) divhist.style.display="none"
  if ( divbtn) divbtn.style.display="block"
  var hrf=self.location.href

  if ( opt == "1" ) 
  {
    hrf=HrefWithoutPrmS(hrf,"&HD")
    hrf=HrefWithoutPrmS(hrf,"&MEDAT")
    hrf=hrf+"&HD=CUSTOMSTATUS"
  }
  self.location.replace(hrf)
}

</script>

</head>

<body>

 <m:exec expr='D ^WLMSHOW($$TMP^WLKM)' />

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
 <iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

</body>
</m:session>
</html>


















































































































































































