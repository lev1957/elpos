<html>
<!-- ----------- w4ordtrt.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4BO")' />
</m:if>

<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^W3CSS' />
<script>

<%@ include file="w1proc.jsp" %>

function ClickDate(dt)
{
  var prm="w4ordtrt.ClickDate;"+dt
  //alert("prm="+prm) 
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("DT",PRM) W 1' varName='PRM' varValue='prm' />
  to="w4sp.jsp?JB="+GetJB()+"&SCR=W4ORDTRT&GLOB=TMPTRT&WIN=ifr&FIRST=1"

  <m:if expr='$$MNCUR^W4PRM'>
  to="w4sp.jsp?JB="+GetJB()+"&SCR=W4ORDTRT&GLOB=TMPTRT&WIN=ifr&FIRST=1"
  </m:if>

  //alert("to="+to) 
  CallIfr(to,"ifr",self,10,"96%","90%","2%","5%")
}

function Back()
{
 BackHref("HRFM")
}

function OnLoad()
{
  GetId("hr<m:out expr='+$H' />").focus()
}
</script>

</head>

<body onLoad="OnLoad()">
<m:exec expr='D ^%W1ARG,^W4ORDTRT' />

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


