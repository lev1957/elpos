<html>
<!-- -------------------- w4hbmasauth.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<script>
function OnLoad()
{
 var auth="<m:out expr='$G(%ARG("code"))' />"
 
 //var cl0="<m:out expr='$G(%ARG("CLIENT"))' />"
 //var cl=btoa("<m:out expr='$G(%ARG("CLIENT"))' />")
 var code="<m:out expr='$G(%ARG("code"))' />"
 //var prm="w4hbmasauth.OnLoad;"+cl+"&"+code
 prm="w4hbmasauth.OnLoad;"+code
 var LF=String.fromCharCode(10)

 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$GETTOKEN^W4HBMSAU(PRM)' varName='PRM' varValue='prm' />

 alert("Auth Code:"+LF+auth+LF+LF+"Client parameters:"+LF+cl0+LF+LF+"After btoa: "+LF+cl+LF+LF+"Token Result:"+LF+a)
}

</script>

</head>


<body onLoad="OnLoad()">
</body>
</m:session>
</html>


















































































































































































