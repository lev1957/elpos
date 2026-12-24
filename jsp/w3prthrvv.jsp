<html>
<!-- ----------------------- W3PRTHRVV.JSP ------------ -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr="D ^%W1ARG,^W3CSS" /> 

<script>
<%@ include file="w1procg.jsp" %>

function Submit()
{
 <m:if expr='$G(%ARG("PRM"))="NEW"'>
  var newmenunm=ClrVl("newmenu")

  if ( newmenunm =="" || newmenunm == " " )
  {
    MsgA("MENUNAMEMUSTBEFILLED")
    return
  }

  var prm="w3prthrhv.Submit;"+ClrVl("newmenu")
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$NEWMENU^W3PRTHR(PRM)' varName='PRM' varValue='prm' />
  var to=HrefWithoutFirst(parent)
  parent.location.replace(to)
  return
 </m:if>

 <m:if expr='$G(%ARG("PRM"))="CHN"'>
  var chnmenunm=ClrVl("chnmenu")

  if ( chnmenunm =="" || chnmenunm == " " )
  {
    MsgA("MENUNAMEMUSTBEFILLED")
    return
  }

  var prm="w3prthrhv.Submit;"+ClrVl("chnmenu")
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$CHNMENU^W3PRTHR(PRM)' varName='PRM' varValue='prm' />

  Back()

  return
 </m:if>
}

function Back()
{
  var to="w3prthrhd.jsp?JB="+GetJB()
  self.location.replace(to)
}

function OnLoad()
{
 <m:if expr='$G(%ARG("PRM"))="NEW"' >
  GetId("newmenu").focus()
 </m:if>

 <m:if expr='$G(%ARG("PRM"))="CHN"' >
  GetId("chnmenu").focus()
 </m:if>
}
</script>
</head>

<body onLoad="OnLoad()" >
  <m:exec expr='D ^W3PRTHRV' />
</body>
</m:session>
</html>




