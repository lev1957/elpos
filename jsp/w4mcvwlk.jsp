<html>
<!--  --------------------- w4mcvwlk.jsp ------------ -->
<head>

<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<style>
 <m:exec expr='D PUT^%W1PRM("SIMUL",1) D ^W3CSM'  />
</style>

<script>

<%@ include file="w1procg.jsp" %>
<%@ include file="w4procl.jsp" %>

function Cust()
{
  return "<m:out expr='$G(%ARG("RKVL"))' />"
}

function MsgClose()
{
  document.getElementById("ifrmsg").style.visibility = "hidden"
  document.getElementById("ifrmsg").src=""
}

function Submit(code)
{
  if ( code !== "" )
  {
   var prm="w4mcvwlk.SUBMIT;"+code
   a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$PUTMYCHCODE^W4HZPRTN(PRM)' varName='PRM' varValue='prm' />
  }
  Back()
}

function Back()
{
  parent.bot.ShowMenu()
}

function OnLoad()
{
}

function UnLoad()
{
}

</script>
</head>

<body onLoad="OnLoad()" onUnload="UnLoad()"">

 <m:exec expr='D ^WMCVWLK($G(%ARG("RKVL")))' />

 <iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

</m:session>

</body>
</html>




























































































































































































































































