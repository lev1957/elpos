<html>
<!-- -------------------- w4edtime.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS,^W4CSS' />

<script>
<%@ include file="w1procg.jsp" %>

function Submit(sh)
{
  var prm="w4edtime.Submit;"+GetVl("TODATE")+";"+GetVl("TOSHAAhrid")+":"+GetVl("TOSHAAmnid")+";"+GetVl("ADSHAAhrid")+":"+GetVl("ADSHAAmnid")+";"+ClrVl("COMMENT")
  //alert("w4edtime.Submit.prm="+prm) 
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SET^W4EDTIME(PRM)' varName='PRM' varValue='prm' />
  //alert("a="+a)
  OrdReview()
}

function OrdReview()
{
  BackHref("HRFORD")
}

function Back()
{
  OrdReview()
}

</script>

</head>

<body>

 <m:exec expr='D ^W4EDTIME' />

</body>
</m:session>
</html>


















































































































































































