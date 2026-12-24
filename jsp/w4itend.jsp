<html>
<!-- -------------------- w4itend.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<script>
function CloseRm()
{
 parent.CloseRemaind()

 <m:if expr='$G(%ARG("HD"))="QNAT"' >
  var pbot=parent.parent.bot
  //alert("pbot="+pbot)
  if ( pbot !== null && pbot !== undefined )
  { 
    pbot.Exit()
  }
 </m:if>
} 

</script>

</head>

<body bgcolor="#fafad2" " >

 <m:exec expr='D ^W4CSS,SHOW^W4ITEND' />

</body>
</m:session>
</html>


















































































































































































