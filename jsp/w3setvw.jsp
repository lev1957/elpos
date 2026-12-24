<html>
<head>
<title>Show "set-items" table</title>
<!-- ---------------- W3SETVW --------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr="D ^%W1ARG" />

<m:exec expr="D ^W3CSS" />
<script>

<%@ include file="w1procg.jsp" %>

var chn=0
function AddChn()
{ chn=chn+1; }

function Close()
{
  //alert("Close")
  parent.ifrHide('MUST')
}

function OnUnload()
{
}
</script>
</head>

<body onUnload='OnUnload()' >

<m:if expr='$G(%ARG("SET"))' >
 <m:exec expr='D ^W3SETVW($G(%ARG("SET")))' />
</m:if>


</m:session>
</body>
</html>



















