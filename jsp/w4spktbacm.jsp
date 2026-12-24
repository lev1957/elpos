<html>
<!-- ----------- w4spktbacm.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<script>
<%@ include file="w1proc.jsp" %>

function BodyLoad()
{
}

function OnLoad()
{
 GetId("TblStr").rows[0].cells[0].focus()
}
</script>

</head>

<body onLoad="OnLoad()" onKeyPress="FindKeyPress()">
<m:exec expr='D ^%W1ARG,^W4CSS,^W4SPKACM' />
</m:session>
</body>
</html>



