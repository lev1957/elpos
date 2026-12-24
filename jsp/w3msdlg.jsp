<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN">
<html>
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<meta name="GENERATOR" content="Created by BlueVoda">
<script>
function wd()
{ return screen.availWidth }

function OnLoad()
{
 //alert("MSDR=<m:out expr='$G(%ARG("MSDR"))' />")
}
</script>

</head>
<body bgcolor="#FFFFFF" onLoad='OnLoad()'>
<table width="100%" cellpadding="0" dir="<m:out expr='$$^%W1DIR' />" >
<tr><td style="font-size:<m:out expr='$$^W3FSZ(24)' />;text-align:center;color:<m:out expr='$$BGHD^W3CSS($$COLOR^W3MSDR(+$G(%ARG("MSDR"))))'/>" >
 <m:if expr='$G(%ARG("MSDR"))'>
  <m:exec expr='D COUNTRY^W3MSDRG D PUT^%W1PRM("LNG",%W1LNG)' />
  <m:out expr='$$H2U^%L1FRM($$NAME^W3MSDR(+%ARG("MSDR")))' />
 </m:if>
</td></tr>
</table>
</body>
</m:session>
</html>




