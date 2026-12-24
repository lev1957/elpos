<html>
<!-- ----------- w4cshlv1.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4CSHLV1")' />
</m:if>
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS,^W4CSS' />

<script>
<%@ include file="w1procg.jsp" %>

function ChoiceDat()
{
 var hrf=self.location.href
 hrf=HrefWithoutPrmS(hrf,"&DAT")
 var dat=GetVl("DAT")
 hrf=hrf+"&DAT="+dat
 self.location.replace(hrf)
}

function Click(dt,tim,k)
{
  var hrf=self.location.href
  PutHrf("HRFC1-S",hrf)
  var el=GetId("td"+k)
  if ( el !==null && el !== undefined ) CurrentBorder(el) 

  var to="w4cshlv2.jsp?JB="+GetJB()+"&DT="+dt+"&TIM="+tim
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
<body class="noselect"  onLoad='OnLoad() style='overflow-y:hidden' >
<m:exec expr='D ^W4CSHLV1' />

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

</m:session>
</body>
</html>






