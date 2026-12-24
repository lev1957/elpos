<html>
<!-- ----------- w3color.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>

<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS' />

<script>
function ClickColor(sh)
{
  sh=sh+""
  dtparent.value=<m:serverExec expr='N A S A=$$^%L1DC($P($G(^[$$^W3MAIN]TMPCLN(JB,SH)),"~"),1) S:+A=0 A="<PUSTO>" W A' varName='SH' varValue='sh' />
  if ( dtparent.value == '<PUSTO>' ) dtparent.value = ""
  parent.ifrHide()
}
</script>

</head>
<body>
<m:exec expr='D ^W3COLOR' />

</m:session>
</body>
</html>




