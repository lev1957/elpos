<html>
<!-- -------------------- w4pcdoc.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS' />

<script>

<%@ include file="w1procg.jsp" %>

function OnLoad()
{
  self.print()

  var hrf=HrefWithoutFirst(self)
  setTimeout(function(){ self.location.replace(hrf) },PRINTDELAY)
}

</script>
</head>

<body onLoad='OnLoad()' >
 <m:exec expr='D ^W4PCDOC' />
 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































