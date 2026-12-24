<html>
<!-- -------------------- w4manyreport.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D INIT^W4DMANY' /> 
<style>
table { cellpadding: 1px }
</style>

<m:exec expr='D ^%W1ARG,^W3CSS' />

<%@ include file="w3dhtml.jsp" %>

<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="w3calc.jsp" %>
<%@ include file="w4mnrep.jsp" %>

function OnLoad()
{
 var prm="w4manyreport.OnLoad;"
 var a=<m:serverExec expr='D PUT^%W1PRM("REPNAME","MANYREPORT") D KILL^%W1PRM("NOBACK2BO") W 1' varName='PRM' varValue='prm' />

 <m:if expr='+$G(%ARG("SHOW"))=.5'>
  CompReport("W4SUM")
 </m:if>

 <m:if expr='$G(%ARG("SHOW"))=1'>
  parent.hd.location.replace("w4repback.jsp?JB="+GetJB())
  var divback=GetId("divback",parent.hd)
  if ( divback ) divback.style.display="block"
 </m:if>
}

</script>
</head>

<body onLoad='OnLoad()' >
 <m:if expr='$G(%ARG("SHOW"))=.5' >
  <m:exec expr='D PUT^%W1PRM("W4DMANY",0) J ^W4SUMDAT($G(%ARG("MEDAT")),$G(%ARG("ADDAT")),JB)' />
  <div align="center">
   <span id="dat"></span><br>
   <input type="text" id="work" size="<m:out expr='$$^W4WORKSZ' />">
   <br>
   <m:out expr='$G(%ARG("MEDAT"))' /> - <m:out expr='$G(%ARG("ADDAT"))' />
  </div>
 </m:if>

 <m:if expr='$G(%ARG("SHOW"))=1' >
  <div align="center">
   <m:exec expr='D ^W4DMANY' />
  </div>
 </m:if>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































