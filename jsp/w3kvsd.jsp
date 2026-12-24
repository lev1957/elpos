<html>
<head>
<!-- ---------------- W3KVSD --------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
</head>

<body>
<div align="center"> 
 <iframe id="ifrkv" width="50%" height="100%" src="w3kvsdk.jsp?JB=<m:out expr='$G(%ARG("JB"))' />&MSD=<m:out expr='$G(%ARG("MSD"))' />" />
</div>
</m:session>
</body>
</html>




