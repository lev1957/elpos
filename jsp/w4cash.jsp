<html>
<!-- ----------- w4cash.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4CASH")' />
</m:if>
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS,^W4CSS D KILL^%W1PRM("CSH2CSR") D:$G(%ARG("HFKD")) PUT^%W1PRM("CSH2CSR",+$G(%ARG("HFKD")))' />

<style>
 .digit {
  font-size:14pt;
 }
</style>

<script>
<%@ include file="w1procg.jsp" %>

function NewCounting()
{
  var hrf=HrefWithoutFirst(self)
  PutHrf("HRFC-S",hrf)
  var to="w4cashc.jsp?JB="+GetJB()+"&NEW=1&ABCN=1&FIRST=1&HFKD=<m:out expr='+$G(%ARG("HFKD"))' />"
  self.location.replace(to)
}

function Click(k,dt,pos,sec)
{
  var el=GetId("td"+k)
  if ( el !==null && el !== undefined ) CurrentBorder(el) 

  var to="w4cashc.jsp?JB="+GetJB()+"&DT="+dt+"&POS="+pos+"&SEC="+sec+"&HFKD=<m:out expr='+$G(%ARG("HFKD"))' />"
  CallIfr(to,"ifr",self,10,"90%","90%","5%","5%")
}

function ClickPos(k,pos,sec)
{
  var el=GetId("td"+k)
  if ( el !==null && el !== undefined ) CurrentBorder(el) 

  var to="w4cashc.jsp?JB="+GetJB()+"&POS="+pos+"&SEC="+sec+"&HFKD=<m:out expr='+$G(%ARG("HFKD"))' />"
  CallIfr(to,"ifr",self,10,"90%","90%","5%","5%")
}

function Back()
{
  BackHref("HRFC",parent)
  return
}

function OnLoad()
{
}

function OnUnload()
{
}

</script>

</head>
<body onUnload='OnUnload()' onLoad='OnLoad()' style='overflow:hidden' >
<m:exec expr='D ^W4CASH' />

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

</m:session>
</body>
</html>






