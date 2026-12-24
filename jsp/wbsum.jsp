<html>
<head>
<!-- ----------------------- wbsum.jsp ----------------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr="D ^%W1ARG,^W4CSS" /> 
<script>

<%@ include file="w1procg.jsp" %>
<%@ include file="w4digit.jsp" %>

function Sbm()
{
 PutHrf("HREF",HrefWithoutFirst(parent))
 
 var prm="w4cardvw.WbLoadCard;WBCARD;LOADC;"+GetVl("rkvid")
 //alert("wbsum,prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D CRORD^WBSUM(PRM) W 1' varName='PRM' varValue='prm' />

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

<m:exec expr="D ^WBSUM" />

</m:session>
</body>
</html>



























