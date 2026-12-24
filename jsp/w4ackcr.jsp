<html>
<!-- ----------- w4ackcr.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W4CSS' />

<script>
<%@ include file="w1procg.jsp" %>
<%@ include file="w4digit.jsp" %>

function Sbm()
{
  var vl=GetVl("rkvid")
  var prm="w4ackcr.Submit;<m:out expr='$G(%ARG("ORD"))' />;"+vl+";<m:out expr='$G(%ARG("HBNOW"))' />"
  //alert("prm="+prm)
  var a=<m:serverExec expr='N A,LK S PRM=$$^W4PRMSRV(PRM) W $$ACKCR^W4ORDVFN(PRM)' varName='PRM' varValue='prm' />
  a=Trim(a)
  if ( a !== '1' )
  { 
    MsgI(a)
    return
  }

  Back()
}

function Cnc()
{
 Back()
} 

function Back()
{ 
 BackHref("HRFVW")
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
<m:exec expr='D ^W4ACKCR' />

<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

</m:session>
</body>
</html>



