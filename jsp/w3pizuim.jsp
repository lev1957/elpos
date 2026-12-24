<html>
<!-- ----------- w3pizuim.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^W3CSS,^W4CSS' />

<script>
<%@ include file="w1procg.jsp" %>

function MimushPizuim(ord)
{
 var prm="MimushPizuim;"+ord
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SETMIMUSH^W3PIZUIM(PRM)' varName='PRM' varValue='prm' /> 
 //alert("a="+a)
 if ( a !== '1' )
 {
   MsgA(a)
 } 

 Back() 
} 

function DelMimushPizuim(ord)
{
 var prm="DelMimushPizuim;"+ord
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$DELMIMUSH^W3PIZUIM(PRM)' varName='PRM' varValue='prm' /> 
 Back() 
} 

function Submit(ord)
{
  var prm="w3pizuim.Submit;"+ord+"~"+ClrVl("pizuim")+"~"+ClrVl("siba")
  prm=prm+"~"+GetVl("dat")
  //alert("prm="+prm) 
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SAVE^W3PIZUIM(PRM)' varName='PRM' varValue='prm' />
  Back()
}

function Back()
{
 <m:if expr='$G(%ARG("WIN"))="IFR"'>
  parent.ifrHide('MUST')
  return
 </m:if>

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
<m:exec expr='D ^W3PIZUIM($G(%ARG("ORD")))' />

</m:session>
</body>
</html>




