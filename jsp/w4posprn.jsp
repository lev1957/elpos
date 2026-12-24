<html>
<!-- -------------------- w4posprn.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W4CSS' /> 

<script>

<%@ include file="w1procg.jsp" %>

function Submit()
{
 var i,pos,ulam,ulid
 var tb=GetId("TbPosPrn")
 var prm="w4posulm.Submit;"
 for ( i=1;i<tb.rows.length;i++)
 {
   pos=ClrNmb(tb.rows[i].cells[0].innerHTML)
   prnid="prn"+pos
   prn=GetId(prnid).value
   prm=prm+pos+";"+prn+"~"
 }
 prm=prm.substr(0,prm.length-1)
 //alert("prm="+prm)
 <m:if expr='+$G(%ARG("ATAR"))=0' >
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D SUBMIT^W4POSPRN(PRM) W 1' varName='PRM' varValue='prm' />
 </m:if>
 MsgA("SAVED")
 Back()
}

function Back()
{
 BackHref("HRFTB")
}
</script>
</head>

<body style="background-color:white">

  <m:exec expr='D ^W4POSPRN' />

</body>
</m:session>
</html>


















































































































































































