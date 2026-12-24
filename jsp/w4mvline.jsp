
<html>
<!-- ----------- w4mvline.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W4CSS' />

<style>
 input[type=button] {
  <m:out expr='$$RAD^W3CSM($$KF^W3CSM("10")_"px")' />
 }
</style>

<script>
<%@ include file="w1procg.jsp" %>

function Back()
{ 
 var prm="w4mvline.Back;"
 var a=<m:serverExec expr='D KILL^%W1PRM("MVLN") W 1' varName='PRM' varValue='prm' />
 
 BackHref("HRFORD")
 var pord=parent.ord
 if ( pord ==null || pord == undefined ) pord=parent.parent.ord
 if ( pord !==null && pord !== undefined ) parent.ord.location.reload()
}

function OnLoad()
{
} 

function OnUnload()
{ 
} 
</script>

</head>
<body onLoad='OnLoad()' onUnload="OnUnload()" >
<m:exec expr='D ^W4MVLINE' />

</m:session>
</body>
</html>



