<html>
<!-- -------------------- wbshowcb.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS' />

<script>
<%@ include file="w1procg.jsp" %>
<%@ include file="wbproc.jsp" %>

function Click(n)
{
 var prm='wbshowb.Click;'+n
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$CLICK^WBSHOWCB(PRM)' varName='PRM' varValue='prm' />
 a=Trim(a)
 if ( a !== '1' )
 {
  WbMsg(a)
  Sleep(2)
 }

 if ( a == '1' )
 {
   MsgI("DONE")
   Sleep(2)
   var to="wbshow.jsp?JB="+GetJB()+"&FIRST=1&PROC=WbFullBack()&NOBACK=1"
   self.location.replace(to)
 }
} 

function OnUnload()
{
 var prm="wbshowcb.Unload"
 var a=<m:serverExec expr='K @$$^W4MAIN("VRM") W 1' varName='PRM' varValue='prm' /> 
}

</script>

</head>

<body onUnload="OnUnload()" >

 <m:exec expr='D ^WBSHOWCB' />

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
 <iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
</body>
</m:session>
</html>


















































































































































































