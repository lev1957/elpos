<html>
<!-- ----------- w4asktlmn.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W4CARDKB" D ^%W1ARG,^W4CSS' />

<script>
<%@ include file="w1procg.jsp" %>

function MainReload()
{
 var to="w4pay.jsp?JB="+GetJB()+"&ORD=<m:out expr='$$GETP^%W1PRM("HZM")' />"
 //alert("MainPayReload.to="+to)
 parent.location.replace(to)
}

function MoveChange2Tip(prm)
{
 var prm="w4asktlmn.MoveChange2Tip;"+prm
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$MOVECHANGE2TIP^W4ASKTLM(PRM)' varName='PRM' varValue='prm' /> 
 a=Trim(a)
 MainReload()
}

function MoveChange2AddPrice(prm)
{
 var prm="w4asktlmn.MoveChange2Tip;"+prm
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$MOVECHANGE2ADDPRICE^W4ASKTLM(PRM)' varName='PRM' varValue='prm' /> 
 a=Trim(a)
 MainReload()
}

function MoveChange2TlOdef(prm)
{
 var prm="w4asktlmn.MoveChange2TlOdef;"+prm
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$MOVECHANGE2TLODEF^W4ASKTLM(PRM)' varName='PRM' varValue='prm' /> 
 a=Trim(a)
 MainReload()
}

function Back()
{
 BackHref("HRFTL")
}

function OnLoad()
{
} 

</script>

</head>

<body onLoad='OnLoad()' onKeyPress="OnKeyPress(event)" >
<m:exec expr='D ^W4ASKTLM($G(%ARG("PRM")))' />

</m:session>
</body>
</html>



