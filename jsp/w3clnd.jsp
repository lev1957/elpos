<html>
<!-- ----------- w3clnd.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<m:exec expr='S EEFROM="W3CLND" D ^W3CSS' />
<%@ include file="w1jbarg.jsp" %>

<script>
function ClickDate(sh)
{
  sh=sh+""
  var dtparent=parent.document.getElementById("DAT")
  var dtv=<m:serverExec expr='N A S SEFROM="W3CLND" S A=$$^%L1DC($P($G(^[$$^W3MAIN]TMPCLN(JB,SH)),"~"),1) S:+A=0 A="NOK" W A' varName='SH' varValue='sh' />
  if (dtv=="NOK") {dtv="";}
  dtparent.value=dtv
  parent.ChangeDat("<m:out expr='$$GET^%W1PRM("CODE")' />")
  parent.ifrHide()
}
</script>

</head>
<body>
<m:exec expr='S EEFROM="W3CLND" D ^%W1ARG,^W3CLND' />

</m:session>
</body>
</html>


