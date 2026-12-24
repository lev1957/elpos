<html>
<!-- ----------- w4ordplc.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^W3CSS' />
<script>

<%@ include file="w1proc.jsp" %>

function ClickDate(dt)
{
  var prm="w4ordplc.ClickDate;"+dt
  //alert("prm="+prm) 
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("DT",PRM) W 1' varName='PRM' varValue='prm' />
  to="w4sp.jsp?JB="+GetJB()+"&SCR=W4ORDPLC&GLOB=TMPPLC&WIN=ifr&FIRST=1"

  <m:if expr='$$MNCUR^W4PRM'>
  to="w4sp.jsp?JB="+GetJB()+"&SCR=W4ORDTRT&GLOB=TMPTRT&WIN=ifr&FIRST=1"
  </m:if>

  //alert("to="+to) 
  CallIfr(to,"ifr",self,10,"96%","96%","2%","2%")
}

function Back()
{
 <%@ include file="w4prsmnback.jsp" %>

 BackHref("HRFM")
}

function OnLoad()
{
  GetId("hr<m:out expr='+$H' />").focus()
}
</script>

</head>

<body onLoad="OnLoad()">
<m:exec expr='D ^%W1ARG,^W4ORDPLC' />

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


