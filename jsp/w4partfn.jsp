
<html>
<!--  ----------- w4partfn.jsp ------------- -->      
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG D ^W4CSS' /> 

<script>
<%@ include file="w1procg.jsp" %>

</script>
</head>

<body>

<m:exec expr='D ^W4PARTFN' />

<iframe name="ifr" id="ifr" class="ifr"></iframe>
</m:session>

</body> 
</html>


















































































