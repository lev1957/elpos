<html>
<!-- -------------------- w4parnewprot.jsp ---------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<head>
<script>  
function Back()
{
  var fr=parent.document.getElementById("ifr")
  if (fr == undefined || fr == null ) return ;
  fr.style.visibility="hidden"
}

</script>
</head> 

<body>

 <m:exec expr='D ^W4PARNEP($G(%ARG("IND")))' />

</body>
</m:session>
</html>


















































































































































































