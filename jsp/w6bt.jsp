
<html>
<!--   ------------------- w6bt.jsp -------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<style>
 .btnrnd {
  font-family:Tahoma,Arial;
  height:<m:out expr='$$^W4KF(40)'/>px;
  font-size:<m:out expr='$$^W3FSZ(16)'/>;
  <m:out expr='$$RAD^W3CSM' />
 }
</style>

<script>

<%@ include file="w1procg.jsp" %>
<%@ include file="w4proc.jsp" %>

function TermOrd()
{
  SaveScrollY(parent.prt,"PRT5")
  ToKioskOrder(parent)
}

function CancelOrd()
{
  var prm="w6bt.CancelOrd"
  var a=<m:serverExec expr='S A=$$TV^W4HZDEL D ^W4CLEAR W 1' varName='PRM' varValue='prm' />

  var to="w4hzgmlz.jsp?JB="+GetJB()+"&FIRST=1"
  parent.location.replace(to)
}

function OnLoad()
{
}

</script>
</head>

<body onLoad="OnLoad()" >

 <m:exec expr='D ^W6BT' />
</m:session>

</body>
</html>























