<html>
<!-- ----------- w4mailzvw.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='N W3CSS S W3CSS("NOBODY")="" D ^%W1ARG,^W4CSS' />

<script>
<%@ include file="w1proc.jsp" %>
<%@ include file="w4digit.jsp" %>

function Back()
{
 parent.ifrHide('MUST','ifr')
}

function ClickMam(lmam)
{
  var hrf=self.location.href
  hrf=HrefWithoutPrmS(hrf,"&LMAM")
  hrf=hrf+"&LMAM="+lmam
  self.location.replace(hrf)
}

function OnLoad()
{
} 

function OnUnload()
{ 
} 
</script>

</head>
<body style="background-color:white" onLoad='OnLoad()' onUnload="OnUnload()" >
<m:exec expr='D BODY^W4MAILZ(JB,$$^%L1DC(+$G(%ARG("DAT")),3))' />

<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
<iframe name="cwindow" id="ifr" class="ifr"></iframe>

</m:session>
</body>
</html>




