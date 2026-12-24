
<html>
<!-- --------------- W3WEBMSG.JSP ----------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<title>Order receive</title>

<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS' />

<head>
<script>
<%@ include file="w1procg.jsp" %>

var tOu 

function OnLoad()
{
 clearTimeout(tOu)
 tOut=setTimeout(function(){self.location.reload()},15000)
}
</script>
</head>

<body onLoad="OnLoad()" >

 <m:exec expr='D MSG^W3RCVRM($G(%ARG("MSDM")),$G(%ARG("MSDR")))' />

</m:session>
</body>
</html>


































