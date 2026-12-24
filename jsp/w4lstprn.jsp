<html>
<!-- ----------- w4lstprn.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<script>

<%@ include file="w1proc.jsp" %>

function BodyLoad()
{
}

function ClickPrint(par)
{
}


function OnLoad()
{
}
</script>

</head>

<body onLoad="OnLoad()" >
<m:exec expr='D ^W4LSTPRN' />
</m:session>
</body>
</html>


