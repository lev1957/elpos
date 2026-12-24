<html>
<!-- -------------------- w4clkrkzrep.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS' />

<script>

<%@ include file="w1proc.jsp" %>

var cnt=0
var cnt1=0 
var sec=0 

function PswOk()
{
 var slr=parent.hd.GetId("slr")
 if ( slr !== null && slr !== undefined  ) slr.checked=true
}

function OnLoad()
{
 <m:if expr='+$G(%ARG("SHOW"))=.5'>
  CompReport("W4CLKRKZ")
 </m:if>
/*
 <m:if expr='$G(%ARG("SHOW"))=1'>
  parent.hd.location.replace("w4repback.jsp?JB="+GetJB())
 </m:if>
*/ 
}

</script>
</head>

<body onLoad='OnLoad()' >
 <m:if expr='$G(%ARG("SHOW"))=.5' >
  <m:exec expr='D PUT^%W1PRM("W4DMANY",0) J GET^W4CLKRKZ(JB,$G(%ARG("MEDAT")),$G(%ARG("ADDAT")),$G(%ARG("FLSLR")))' />
  <div align="center">
   <input type="text" id="work" size="<m:out expr='$$^W4WORKSZ' />">
  </div>
 </m:if>

 <m:if expr='$G(%ARG("SHOW"))=1' >
  <m:exec expr='D ^W4CLKRKZ' />
  <m:exec expr='N NEWMENU S NEWMENU=1 D QUERYMN^%W1PC' /> <!-- QUERIES LIST -->
 </m:if>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































