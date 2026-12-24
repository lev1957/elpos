<html>
<!-- -------------------- wbshow.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS' />

<script>
<%@ include file="w1procg.jsp" %>
<%@ include file="wbproc.jsp" %>

function Submit(proc)
{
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

  var prm="wbshow.PrintStatus;"+FUNC
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PCTL^WBSTAT($$HDFUNC^WBSTAT(PRM)_"!") W 1' varName='PRM' varValue='prm' />
  MsgI("DONE")
}

function Back()
{
 <m:if expr='$$^WBPARAM("ORD")=""' >
  parent.ifrHide("MUST","ifr") 
  return
 </m:if>

 <m:if expr='$$^WBPARAM("ORD")="PAY"' >
  BackHref("HRFBLPAY",parent)
  return
 </m:if>

 BackHref("HRFHZ",parent)
}

</script>

</head>

<body>

 <m:exec expr='D ^WBSHOW($$TMP^WBSTAT)' />

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
 <iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

</body>
</m:session>
</html>


















































































































































































