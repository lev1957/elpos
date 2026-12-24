<html>
<!-- -------------------- w4parmhreport.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS' />

<style>
 td {
  padding-right:10px;
 }
</style> 

<script>

<%@ include file="w1proc.jsp" %>

function OnLoad()
{
}

</script>
</head>

<body onLoad='OnLoad()' >

 <m:exec expr='D ^W4PARMH' />

</m:session>
</body>
</html>


















































































































































































