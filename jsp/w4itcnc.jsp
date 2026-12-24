<html>
<!-- ----------- w4itcnc.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:if expr='+$$BONNEW^W4PRM=0'>
 <m:exec expr='S W3CSS("NOBODYURL")=1 D ^%W1ARG,^W4CSS' />
</m:if>

<m:if expr='+$$BONNEW^W4PRM'>
 <%@ include file="w4boncss.jsp" %>
</m:if>

<style>
td { font-weight:bold } 
</style>

<script>
<%@ include file="w1procg.jsp" %>


function Close()
{
 //parent.ifrHide('MUST') 
 parent.ItCncClose()
}

function OnLoad()
{
}
</script>

</head>

<body style="background-color:white">
<m:exec expr='D ^W4ITCNC' />

</m:session>
</body>
</html>






