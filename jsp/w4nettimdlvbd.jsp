<html>
<head>
<!-- --------------------- W4NETTIMDLVBD.JSP --------------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<m:exec expr='S JB=$G(%ARG("JB")) D ^%W1ARG,^W3CSS D PUT^%W1PRM("MSDR",$G(%ARG("MSDR"))) S %W1LNG=$$GET^%W1PRM("LNG") S:%W1LNG["UNDEF" %W1LNG="H"' />

<%@ include file="w1jbarg.jsp" %>

<script>
<%@ include file="w1procg.jsp" %>

function OnLoad()
{
}
</script>

</head>

<body onLoad='OnLoad()'>
<div align="center" >
</div>
</m:session>
</body>
</html>

