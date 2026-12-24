<html>
<!-- -------------------- w1tomst ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<script>
function End()
{
  var to="w1u.jsp"
  var prm="w1tomst"
  var a=<m:serverExec expr='W $$RES^W1TOMST' varName='PRM' varValue='prm' />
  alert(a)
  self.location.replace(to)
}

function OnLoad()
{
  setTimeout('End()',20000)
}

</script>

</head>

<body onLoad="OnLoad()" >
<div align="center">
 <m:exec expr='D ^W1TOMST' />
</div>
</body>
</m:session>
</html>


















































































































































































