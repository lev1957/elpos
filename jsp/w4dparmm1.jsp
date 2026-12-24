<html>
<!-- ----------- w4dparmm1.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S EEFROM="W4BO" D ^W3CSS' /> 
 
<style>
 body { background-color: lightyellow }
 span { font-size:11pt }
 table { font-size:9pt; background-color:white }
 th { background-color:brown; color: white }
</style>

<script>

<%@ include file="w1procg.jsp" %>

function Close()
{
 var ifrid='<m:out expr='$G(%ARG("MYID"))' />'
 parent.ifrHide('MUST',ifrid)
 var rkv=GetId("rkvid",parent)
 if ( rkv !== null && rkv !== undefined ) rkv.focus()
}

function OnLoad()
{
}
</script>

</head>

<body onLoad="OnLoad()" >
<m:exec expr='D ^W4DPMM1($G(%ARG("PAR")),$G(%ARG("MEDT")),$G(%ARG("ADDT")))' />
</m:session>
</body>
</html>





