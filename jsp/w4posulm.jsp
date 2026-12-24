<html>
<!-- -------------------- w4posulm.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W4CSS' /> 

<script>

<%@ include file="w1procg.jsp" %>

function Save()
{
  Submit()
}

function Submit()
{
 var i,pos,ulam,ulid
 var tb=GetId("TbPosUlm")
 var prm="w4posulm.Submit;"
 for ( i=1;i<tb.rows.length;i++)
 {
   pos=ClrNmb(tb.rows[i].cells[0].innerHTML)
   ulid="ulam"+pos
   ulam=GetId(ulid).value
   prm=prm+pos+";"+ulam+"~"
 }
 prm=prm.substr(0,prm.length-1)
 //alert("prm="+prm)
 <m:if expr='+$G(%ARG("ATAR"))=0' >
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D SUBMIT^W4POSULM(PRM) W 1' varName='PRM' varValue='prm' />
 </m:if>
 <m:if expr='+$G(%ARG("ATAR"))' >
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D SUBMIT^W4POSATR(PRM) W 1' varName='PRM' varValue='prm' />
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

<body class="noselect" >

 <m:if expr='+$G(%ARG("ATAR"))=0' >
  <m:exec expr='D ^W4POSULM' />
 </m:if>

 <m:if expr='+$G(%ARG("ATAR"))' >
  <m:exec expr='D ^W4POSATR' />
 </m:if>

</body>
</m:session>
</html>


















































































































































































