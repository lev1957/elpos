<html>
<!-- -------------------- w4posmskshow.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS,^W4CSS' />

<style>
 <m:exec expr='D ^W3CSM' />
 td,th {
  font-size:<m:out expr='$$^W3FSZ(22)' /> 
 }
</style>

<script>
<%@ include file="w1proc.jsp" %>

function Back()
{
 parent.ifrHide('MUST','ifr')
}

</script>
</head>

<body>

 <m:exec expr='S %ARG("ZAG")=1 K @$$^W4TMPORD M @$$^W4TMPORD=@$$GL^W4POSMSK@(%ARG("HZMSK")) D ^W4HZORD("") K @$$^W4TMPORD' />

</body>
</m:session>
</html>


















































































































































































