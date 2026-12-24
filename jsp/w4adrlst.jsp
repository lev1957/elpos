
<html>
<!-- ----------- w4adrlst.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<script>
<%@ include file="w1prcg.jsp" %>

function Choice(Ind)
{
 var prm="w4adrlst.Choice;"+Ind
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SETADR^W3ORDDET(PRM)' varName='PRM' varValue='prm' /> 
 //alert("w4adrlst.a="+a)
 
 var hrf=HrefWithoutFirst(parent)
 hrf=HrefWithoutPrmS(hrf,"&MULTYADR")
 hrf=hrf+"&MULTYADR=1"
 parent.location.replace(hrf)
}

function Close()
{
  parent.ifrHide('MUST',"ifr")
  return
}

</script>

</head>

<body>
<m:exec expr='D ^W4ADRLST' />
</m:session>
</body>
</html>


