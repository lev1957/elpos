<html>
<head>
<!-- ---------------- W3MVCHZG --------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<m:exec expr='K JB' />
<m:setSessionId expr='$$^%W1SsID("W3MVC")' />
<m:exec expr='D PUT^%W1PRM("MSD",$G(%ARG("MSD")))' />

<script>

<m:exec expr='D PARSE^%W1JS' />

<%@ include file="w1procg.jsp" %>

function GetTblMvc()
{ 
 return document.getElementById("TblMvc")
} 

</script>
</head>
<body style="background-image:url('w3vertred.png')">
<%@ include file="w1toltip.jsp" %>
<m:exec expr='D ^W3MVCHZG' />
</m:session>
</body>
</html>




