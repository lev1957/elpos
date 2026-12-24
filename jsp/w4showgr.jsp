<html>
<!-- ----------- w4showgr.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<script>
<%@ include file="w1procg.jsp" %>

function BodyLoad()
{
}

function Close()
{
 var ifrid='<m:out expr='$G(%ARG("MYID"))' />'
 var rkv=GetId("rkvid",parent)
 if ( rkv !== null && rkv !== undefined ) rkv.focus()
 parent.ifrHide('MUST',ifrid)
}

function OnLoad()
{
}
</script>

</head>

<body onLoad="OnLoad()" >
<m:exec expr='D ^W4SHOWGR($G(%ARG("KV")))' />
</m:session>
</body>
</html>





