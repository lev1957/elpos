<html>
<!-- -------------------- w3trmpr.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS' />

<script>
<%@ include file="w1procg.jsp" %>

function Close()
{
   parent.ifrHide('MUST')
}
var t
function OnLoad()
{
 t=setTimeout("self.location.reload()",20000)
}
</script>

</head>

<body onLoad="OnLoad()">

 <m:exec expr='D ^W3TRMPR' />

</body>
</m:session>
</html>


















































































































































































