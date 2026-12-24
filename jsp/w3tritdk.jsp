<html>
<head>
<!-- ---------------- W3TRITDK --------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr="D ^%W1ARG,^W3CSS" />
<m:if expr="$G(MSD)" >
  <m:exec expr='D PUT^%W1PRM("MSD",MSD)' />
</m:if>

<script>

<m:exec expr='D PARSE^%W1JS' />

<%@ include file="w1procg.jsp" %>
<%@ include file="w1tbl.jsp" %>

function Vsv()
{
 parent.hd.AddChn()
 parent.par.location.replace("w3tritdk.jsp?JB=<m:out expr="$G(JB)" />&MSD=<m:out expr='$G(%ARG("MSD"))' />&CDKV=<m:out expr='$G(%ARG("CDKV"))' />")
}
</script>
</head>

<body>
<m:exec expr='D ^W3TRITDK' />
</m:session>
</body>
</html>




