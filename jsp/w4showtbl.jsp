<html>
<!-- ----------- w4showtbl.jsp ------------- -->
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
 var rkv=GetId("fromtbl",parent)
 if ( rkv !== null && rkv !== undefined ) rkv.focus()
 parent.ifrHide('MUST',ifrid)
}

function OnLoad()
{
}
</script>

</head>

<body onLoad="OnLoad()" >
<m:exec expr='D ^W4SHOWTB' />
</m:session>
</body>
</html>





