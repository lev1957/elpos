

<html>
<!-- -------------------- w4showdoc.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4SHOWD")' />
</m:if>

<script>

<%@ include file="w1procg.jsp" %>

function OnLoad()
{
 var ifr=GetId("ifrshow")
 var prm='<m:out expr='$G(%ARG("LINK"))' />'
 //alert("prm0="+prm)
 prm=escape(prm)
 //alert("prm="+prm)
 var a=<m:serverExec expr='W $$^W4SHOWD(PRM)' varName='PRM' varValue='prm' />
 a=Trim(a)
 //alert("a="+a)
 var lnk=unescape(a)
 //alert("lnk="+lnk)
 ifr.src=lnk
}

</script>
</head>

<body onLoad="OnLoad()">

<iframe style="width:100%; height:98%" id="ifrshow" />

</body>
</m:session>
</html>


















































































































































































