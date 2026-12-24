<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<title>Slashdot's Menu</title>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S MSD=99999 D ^%W1ARG,^W3CSS' />
<m:if expr="'$D(JB)">
 <m:exec expr="K ^TMPFL(JB)" />
 <m:setSessionId expr='$$^%W1SsID("W3ORD")' />
</m:if>

<script>
function ShowGr(Gr,Pr)
{
 Pr=1-Pr
 //alert("Gr="+Gr+"  Pr="+Pr)
 var hr=self.location.href
 var vp=hr.indexOf("?")
 if (vp>-1) hr=hr.substr(0,vp)
 var to=hr+"?GROUP="+Gr
 to=to+"#A"+Gr
 //alert("Pr="+Pr+"  to="+to)
 self.location.replace(to)
}
</script>
</head>

<body style="background-color:#eaeaea">
<script>
 //alert("GROUP=<m:out expr='%ARG("GROUP")' />")
</script>
<div align="center">
<span style="color:d90300;font-size:<m:out expr='$$^W3FSZ(24)' />"><m:out expr='$$H2U^%L1FRM(^W3MSD(MSD))_" : "_$$^%W1DICT("MENU")' /></span>
<br /><br />
<m:exec expr="D ^W3SDMENU(MSD)" />
</div>
</body>
</m:session>
</html>
