<html>
<!-- --------------------- W3ORDLSP.JSP ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS' />
<script>
function Print()
{ window.print()
 // parent.ord.location.replace("w3rcvord.jsp?PC=<m:out expr="$G(PC)" />&MEDAT=<m:out expr="$G(MEDAT)" />&ADDAT=<m:out expr="$G(ADDAT)" />")
 <m:if expr='$G(%ARG("PC"))' >
  parent.hd.ShowList()
 </m:if>
 <m:if expr='+$G(%ARG("PC"))=0' >
 self.location.replace("w3ordls.jsp?JB=<m:out expr='$G(%ARG("JB"))' />&MEDAT=<m:out expr='$G(%ARG("MEDAT"))' />&ADDAT=<m:out expr='$G(%ARG("ADDAT"))' />&CODE=<m:out expr='$G(%ARG("CODE"))' />")
 </m:if>
}
</script>
</head>

<body onLoad="Print()">
<m:exec expr="D ^W3ORDLSP($G(PC))" />
</m:session>
</body>
</html>

















































































