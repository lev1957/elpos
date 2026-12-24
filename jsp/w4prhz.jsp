
<html>
<!-- --------------- W4PRHZ.JSP ----------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<title>Items per waiters sale report</title>
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D INIT^W4PRHZ' />

<%@ include file="w800.jsp" %>

<script>
<%@ include file="w1procg.jsp" %>

function Back()
{
 <%@ include file="w4prsmnback.jsp" %>
}

function OnLoad()
{
 var hrf=HrefWithoutFirst(self)
 PutHrf("HRFREP",hrf)
}
</script>

<body onLoad="OnLoad()">
   <m:if expr='+$$NEWMENU^W4PRM=0'>
    <m:exec expr='D ^%W1HD("ITEMSSALEPERORDERSREPORT")' /> 
</m:if>
    <m:exec expr='S %REPN=$G(%ARG("REPN")) S @$$^%W1GLPRM("REPN")=%REPN' />
    <m:exec expr='D ^W4PRHZ(%REPN)' /> 

    <m:if expr="$$ISQUERY^%W1PC" >
      <m:exec expr='N NEWMENU S NEWMENU=1 D QUERYMN^%W1PC' /> <!-- QUERIES LIST -->
    </m:if>  

    <m:if expr="'$$ISQUERY^%W1PC" >
     <script> 
      self.location.replace("w1query.jsp?JB=<m:out expr='+$G(JB)' />&FIRST=1")
     </script>
    </m:if>
</body>
</m:session>
</html>


































