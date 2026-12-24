<html>
<!-- -------------------- w4zmrkrep.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS' />

<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="w4gfltr.jsp" %>

var cnt=0
var cnt1=0 
var sec=0 

function OnLoad()
{
 <m:if expr='($G(%ARG("SHOW"))=0)=0'>
  parent.hd.location.replace("w4repback.jsp?JB="+GetJB())
 </m:if>
}

</script>
</head>

<body onLoad='OnLoad()' onMouseDown="ifrHide('MUST')" >

 <div align="center">
  <m:exec expr='D ^W4ZMRK($G(MEDAT),$G(ADDAT))' />
 </div>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































