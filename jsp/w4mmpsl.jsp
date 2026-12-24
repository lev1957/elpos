<html>
<!-- -------------------- w4mmpsl.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='N W3CSS S W3CSS("NOBODYURL")=1 D ^%W1ARG,^W3CSS' />

<script>
<%@ include file="w1procg.jsp" %>

function Close()
{
 //alert("Close")
 var a=parent.DhtmlClose()
}

</script>

</head>

<body>

 <m:exec expr='D ^W4MMPSL' />

</body>
</m:session>
</html>


















































































































































































