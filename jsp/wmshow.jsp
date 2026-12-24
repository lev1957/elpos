<html>
<!-- -------------------- wmshow.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS' />

<script>
<%@ include file="w1procg.jsp" %>
<%@ include file="wmproc.jsp" %>

function Submit(proc)
{
 //alert("Submit")
 <m:if expr='$G(%ARG("ONESW"))'> 
  var prm="wmshow.Submit"
  var a=<m:serverExec expr='W $$^W4PAYCA($$GETP^%W1PRM("HZM"))' varName='PRM' varValue='prm' />
  //alert("a="+a)
  a=Trim(a)
  var er=ParseTxt(a,";",1,1)
  var er1=ParseTxt(a,";",2,2)
  if ( er !== "OK" )
  { 
    MsgI(er,er1)
    Sleep(2)
  }
  var to="w4pay.jsp?JB="+GetJB()
  parent.location.replace(to) 
  return
 </m:if>

 //alert("proc="+proc)
 eval("parent."+proc)
}

function Bonus(vd)
{
  var prm="wmshow.Bonus;"+vd
  var a=<m:serverExec expr='N MPBON S MPBON=$$^W4PRMSRV(PRM) W $$TSHMP^WMPAY($$ITRA^W4HZMST(+$$GETP^%W1PRM("HZM")))' varName='PRM' varValue='prm' />
  a=Trim(a)
  //alert("Bonus.a="+a)
  var er=ParseTxt(a,"\\",1,1) 
  if ( er !=='0' && a.indexOf('\\')<0 || er == "ERRCD" )
  { 
   WmMsg(a)
   return
  }
  var to="wmshow.jsp?JB="+GetJB()+"&PAID=1&FIRST=1"
  self.location.replace(to)
  return
 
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

  var prm="wmshow.PrintStatus;"+FUNC
  if ( FUNC == 'BALANCE' )
  {
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PC^WMGETINF W 1' varName='PRM' varValue='prm' />
  }

  MsgI("DONE")
}

function Back()
{
 var phrf=parent.location.href
 <m:if expr='$$^WMPARAM("ORD")=""' >
 if ( phrf.indexOf("wmshow.jsp") < 0 )
 { 
  parent.ifrHide("MUST","ifr") 
  return
 }
 </m:if>

 <m:if expr='$$^WMPARAM("ORD")="PAY"' >
  BackHref("HRFMPPAY",parent)
  return
 </m:if>

 //alert("HRFMP")
 BackHref("HRFMP",parent)
}

</script>

</head>

<body>

 <m:exec expr='D ^WMSHOW' />

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
 <iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

</body>
</m:session>
</html>


















































































































































































