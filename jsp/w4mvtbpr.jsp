<html>
<head>
<!-- ----------------------- w4mvtbpr.jsp ----------------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<style>
</style>
<script>
<%@ include file="w1prcg.jsp" %>

function ViewOrd(ord)
{
 var to="w4ordvw.jsp?JB="+GetJB()+"&ORD="+ord+"&VIEW=1&OPNWND=1&FIRST=1"
 //alert("ViewOrd.ord="+ord)
 var wincsr=window.open(to,"","toolbar=yes,location=1,scrollbars=0,directories=1,width='98%',height='98%'");
}

function ToOrder(ord)
{
 var to="w4ordvw.jsp?JB="+GetJB()+"&ORD="+ord+"&FIRST=1"
 parent.parent.location.replace(to)
}

</script>
</head>

<body>

<m:exec expr='D ^W4MVTBPR($G(%ARG("DT")))' />

</m:session>
</body>
</html>



























