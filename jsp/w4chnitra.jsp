<html>
<!--  --------------------- w4chnitra.jsp ------------ -->
<head>

<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S EEFROM="W3HZPRTN" D ^%W1ARG,^W3CSS' /> 

<script>

<%@ include file="w1prcg.jsp" %>

function Submit()
{
 var cd='<m:out expr='$G(%ARG("CODE"))' />'
 var plus=GetVl("plus")
 var minus=GetVl("minus")
 var qn=+plus+(+minus)
 var prm="w4chnita.Submit;"+cd+";"+qn
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SBM^W4CHNITR(PRM)' varName='PRM' varValue='prm' />
 //alert("a="+a)
 parent.location.reload()
}

function Back()
{
 parent.ifrHide('MUST')
}

function OnLoad()
{
}

</script>
</head>

<body onLoad="OnLoad()">

<m:exec expr='D ^W4CHNITR($G(%ARG("CODE")))' /> 
</m:session>

</body>
</html>




























































































































































































































































