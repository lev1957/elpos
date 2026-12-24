<html>
<head>
<title>Create & update "customer-items" prices list</title>
<!-- ---------------- W3LKPIDK --------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W3LKPIDK" D ^%W1ARG K ^TMPLAST(JB)' />

<m:exec expr='S EEFROM="W3LKPIDK" D ^W3CSS' />
<script>

<m:exec expr='D PARSE^%W1JS' />

<%@ include file="w1procg.jsp" %>
<%@ include file="w1tbl.jsp" %>

function ClickLMam()
{
 var hrf=self.location.href
 hrf=HrefWithoutPrmS(hrf,"&LMAM")
 var lmam=GetVl("lmam")
 hrf=hrf+"&LMAM="+lmam
 var prm=lmam
 var a=<m:serverExec expr='D:+PRM=0 PLUSMAM^W3PARLKH D PUT^%W1PRM("LMAM",PRM) W 1' varName='PRM' varValue='prm' />
 self.location.replace(hrf)
}

function OnLoad()
{
}
</script>
</head>

<body onLoad="OnLoad()">
<m:exec expr='D ^W3PARLKH' />
</m:session>
</body>
</html>




