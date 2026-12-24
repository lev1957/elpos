<html>
<!-- -------------------- w4pzltm.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS,^W4CSS' />

<script>
<%@ include file="w1procg.jsp" %>

function Submit(sh)
{
  var prm="w4pzltm.Submit;"+sh+";"+GetVl("TOSHAAhrid")+":"+GetVl("TOSHAAmnid")
  //alert("prm="+prm) 
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SET^W4PZLTM(PRM)' varName='PRM' varValue='prm' />
  //alert("a="+a)
  OrdReview()
}

function OrdReview()
{
   var pord=parent.ord
   if ( pord == null || pord == undefined ) pord=parent.parent.ord
   if ( pord == null || pord == undefined ) pord=parent.parent.parent.ord
   if ( pord == null || pord == undefined ) return
   pord.location.reload()
}


</script>

</head>

<body>

 <m:exec expr='D ^W4PZLTM($G(%ARG("W4SBM")))' />

</body>
</m:session>
</html>


















































































































































































