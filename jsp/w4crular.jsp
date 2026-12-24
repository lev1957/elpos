<html>
<!-- ----------- w4crular.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<script>
<%@ include file="w1procg.jsp" %>

function ClickArch(nm,nmi)
{
 //alert("nm="+nm)
 var prm="w4crular.ClickArch;"+nm

 <m:if expr='+$G(%ARG("DEL"))=0'>
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D LOAD^W4CRULAR(PRM) W 1' varName='PRM' varValue='prm' />
  var to="w4crulam.jsp?JB="+GetJB()+"&UR=0"
  parent.location.replace(to)
  return
 </m:if>

 <m:if expr='+$G(%ARG("DEL"))'>
  var nm1=unescape(nmi)
  var yes=confirm(Txt4Msg("AREYOUSUREDELARCH",nm1))
  if ( yes )
  { 
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D DEL^W4CRULAR(PRM) W 1' varName='PRM' varValue='prm' />
   MsgA("DELETED")
  }

  var to=HrefWithoutFirst(parent)
  parent.location.replace(to)
  return
 </m:if>

}

function Back()
{
  parent.ifrHide('MUST')
}

function OnLoad()
{
}
</script>

</head>

<body onLoad="OnLoad()" >
 <m:exec expr='D ^%W1ARG,^W4CRULAR' />
</m:session>
</body>
</html>


