
<html>
<!-- ----------- w4chncour.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W4CSS' />

<script>
<%@ include file="w1procg.jsp" %>

function Submit()
{
  var vl=GetVl("psl")
  var prm="w4chncour.ClickCourier;"+vl
  //alert("prm="+prm)
  var a=<m:serverExec expr='N A S PRM=$$^W4PRMSRV(PRM) D PUT^W4HZMST($$GETP^%W1PRM("HZM"),"PSL",PRM) W 1' varName='PRM' varValue='prm' />

  Back()
}

function Back()
{ 
 BackHref("HRFVW",parent)
}

function OnLoad()
{
} 

function OnUnload()
{ 
} 
</script>

</head>
<body onLoad='OnLoad()' onUnload="OnUnload()" >
<m:exec expr='D ^W4CHCOUR' />

</m:session>
</body>
</html>



