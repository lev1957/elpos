<html>
<!-- -------------------- w4chnrcv.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS,^W4CSS' />

<script>
<%@ include file="w1procg.jsp" %>

function ChoiceRcvr()
{
  var rcvr=GetVl("SelRcvr")
  if ( rcvr == "" ) return
  var prm="w4chnrcv.ChoiceRcvr;"+rcvr
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SET^W4CHNRCV(PRM)' varName='PRM' varValue='prm' />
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

 <m:exec expr='D ^W4CHNRCV' />

</body>
</m:session>
</html>


















































































































































































