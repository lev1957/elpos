<html>
<!-- ------------------- w3unitterm.jsp --------------- -->
<head>
<title>Message</title>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr="D ^%W1ARG,^W3CSS" />
<head>
<script>
function Finish()
{
 self.close()
}
</script>

</head>
<body dir="<m:out expr='$$^%W1DIR' />" >

<div align="center" >

<m:exec expr="D ^%W1ARG,^W3UTERM" />

</div>

</m:session>
</body>
</html>















































