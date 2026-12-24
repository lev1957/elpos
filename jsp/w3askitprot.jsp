<html>
<!-- ----------- w3askitprot.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W4CSS' />

<script>
<%@ include file="w1procg.jsp" %>

function Back()
{
 <m:if expr='$G(%ARG("PROT"))'>
  BackHref("HRFB")
  return 
 </m:if>

 BackHref("HRFIT")
}

function OnLoad()
{
  //alert("w4prndocs.OnLoad")
}
</script>

</head>

<body onLoad='OnLoad()'>
<m:exec expr='D ^W3ASKITP' />

<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

</m:session>
</body>
</html>






