<html>
<head>
<!-- ----------------------- wmsum.jsp ----------------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr="D ^%W1ARG,^W4CSS" /> 
<script>

<%@ include file="w1procg.jsp" %>
<%@ include file="w4digit.jsp" %>
<%@ include file="wmproc.jsp" %>

function Sbm()
{
 <m:if expr='$$^WMPARAM("ORD")="PAY"'>
  var prm="wmsum.Sbm;"+GetVl("rkvid")
  var a=<m:serverExec expr='S SUM=$$^W4PRMSRV(PRM) W $$TSHMP^WMPAY(SUM)' varName='PRM' varValue='prm' />
  a=Trim(a)
  var er=ParseTxt(a,"\\",1,1) 
  if ( er !=='0' && a.indexOf('\\')<0 || er == "ERRCD" )
  { 
   WmMsg(a)
   return
  }
  var to="wmshow.jsp?JB="+GetJB()+"&PAID=1&FIRST=1"
  parent.WmShowTo(to)
  parent.parent.bt.location.href="w3stam.jsp?JB="+GetJB()
  return
 </m:if>

 PutHrf("HREF",HrefWithoutFirst(parent))
 
 var prm="w4cardvw.WmLoadCard;WMCARD;LOADC;"+GetVl("rkvid")
 //alert("wmsum,prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D CRORD^WMSUM(PRM) W 1' varName='PRM' varValue='prm' />

 // --> w4pay -> payment ->w4payfn.jsp --> Exit() -> SNDLOAD^W4PAYFN

 var to="w4pay.jsp?JB="+GetJB()+"&FIRST=1"
 parent.location.replace(to)
} 


function Cnc()
{
 parent.ifrHide('MUST','<m:out expr='$G(%ARG("MYID"))'/>')
}

function ChangeCursor(El)
{
  El.style.cursor="pointer"
} 

</script>
</head>

<body>

 <iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

 <table class="hdvw" width="100%" border="1">
 <tr>
  <td dir="<m:out expr="$$^%W1DIR" />" class="sheetheader" >
   <m:exec expr='W $$^%W1DICT("TYPESUM")' />
  </td>
 </tr>
 </table>

<m:exec expr="D ^WMSUM" />

</m:session>
</body>
</html>



























