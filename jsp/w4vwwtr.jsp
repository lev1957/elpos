<html>
<!-- ----------- w4vwwtr.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<style>
 <m:exec expr='D PUT^%W1PRM("SIMUL",1) D ^W3CSM'  />
</style>

<script>

<%@ include file="w1procg.jsp" %>

function ClickItem(item)
{
 parent.ShowPage(item)
}

function Close()
{
 parent.ShowPage('')
}

function OnLoad()
{
}
</script>

</head>

<body onLoad="OnLoad()" >
<m:exec expr='D ^W4VWWTR' />
</m:session>
</body>
</html>


