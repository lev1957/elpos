<html>
<!-- ----------- w3lklist.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<script>

<%@ include file="w1proc.jsp" %>

function BodyLoad()
{
 
}
function ClickCust(sh)
{
}
</script>

</head>
<body>
<m:exec expr='D ^%W1ARG,^W3LKLIST' />

</m:session>
</body>
</html>


