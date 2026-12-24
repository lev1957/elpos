<html>
<head>
<!-- ---------------- W4RSTGOIDK --------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr="D ^%W1ARG,^W3CSS" />

<m:if expr="$G(MSD)" >
  <m:exec expr='D PUT^%W1PRM("MSD",MSD)' />
</m:if>

<script>

<m:exec expr='D PARSE^%W1JS' />

function SetChn()
{
 //alert("SetChn")
 setCookie("CHNPRT"+GetJB(),'1',1)
}

</script>
</head>

<body >
<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<m:exec expr='D ^W4RSTGO' />
</m:session>
</body>
</html>




