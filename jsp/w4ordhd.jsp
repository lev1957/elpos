<html>
<!-- -------------------- w4ordhd.jsp --------------->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^W4CSS' />

<script type="text/javascript">

var acnCount=0;
var tou;

<%@ include file="w1proc.jsp" %>

<m:exec expr="D READONLY^%W1JS" />

</script>
<script>


function Fill(nmb)
{
 var prm="w4ordhd.Fill;"+nmb
 var a=<m:serverExec expr='N NMB S NMB=$$^W4PRMSRV(PRM) D FILL^W3ORDHD(NMB) W 1' varName='PRM' varValue='prm' />
}

function ShowSrc(Show)
{
 //alert("showsrc="+Show)
 if (parent.hip===undefined) return
 if (parent.hip===null) return
 parent.hip.location.replace("w3hzhip.jsp?JB=<m:out expr='$G(%ARG("JB"))' />&SHOW="+Show);
}

</script>
</head>

<body onClick="ifrHide('body')">
<m:exec expr='D ^%W1ARG' />
<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<m:exec expr='D ^W4ORDHD("IN",$G(%ARG("CODE")))' />

</m:session>
</body>
</html>













































































































































