<html>
<!-- ----------- w4pizuim.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W4PIZUIM" D ^W3CSS,^W4CSS' />

<script>
<%@ include file="w1procg.jsp" %>

function MimushPizuim(ord)
{
 var prm="MimushPizuim;"+ord
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SETMIMUSH^W4PIZUIM(PRM)' varName='PRM' varValue='prm' /> 
 Back() 
} 

function DelMimushPizuim(ord)
{
 var prm="DelMimushPizuim;"+ord
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$DELMIMUSH^W4PIZUIM(PRM)' varName='PRM' varValue='prm' /> 
 Back() 
} 

function Submit(ord)
{
  var prm="w4pizuim.Submit;"+ord+"~"+ClrVl("pizuim")+"~"+ClrVl("siba")
  prm=prm+"~"+GetVl("dat")
  //alert("prm="+prm) 
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SAVE^W4PIZUIM(PRM)' varName='PRM' varValue='prm' />
  Back()
}

function Back()
{
  BackHref("HREF")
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
<m:exec expr='D ^W4PIZUIM($G(%ARG("ORD")))' />

</m:session>
</body>
</html>



