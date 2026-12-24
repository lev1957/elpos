<html>
<!-- -------------------- w4yomrep.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS' />

<script>

<%@ include file="w1proc.jsp" %>

var cnt=0
var cnt1=0 
var sec=0 

function ClickMam(lmam)
{
  var hrf=self.location.href
  hrf=HrefWithoutPrmS(hrf,"&LMAM")
  hrf=hrf+"&LMAM="+lmam
self.location.replace(hrf)
}

function OnLoad()
{
 <m:if expr='($G(%ARG("SHOW"))=0)=0'>
  parent.hd.location.replace("w4repback.jsp?JB="+GetJB())
 </m:if>
}

</script>
</head>

<body onLoad='OnLoad()' >

 <div align="center">
  <m:exec expr='D ^W4YOM' />
 </div>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































