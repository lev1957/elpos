<html>
<!-- ----------------------- W4LKWKHD.JSP ------------ -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr="D ^%W1ARG,^W3CSS" /> 

<script>

<%@ include file="w1procg.jsp" %>

function Back()
{
 BackHref('HREFDLV',parent)
}

var chn=0


function OnLoad()
{
}
</script>
</head>

<body style="<m:out expr='$$BGHDORD^W3CSS($$COLOR^W3CSS)' />" onLoad="OnLoad()" >
<m:exec expr='D ^%W1HD("CUSTWEEKTABLE","",1)' />
</body>
</m:session>
</html>




