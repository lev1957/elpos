<html>
<!-- -------------------- w4repscrbd.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS' />

<%@ include file="w3dhtml.jsp" %>
<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="w4procl.jsp" %>
<%@ include file="w3calc.jsp" %>
<%@ include file="w4search.jsp" %>

function OnLoad()
{
 <m:if expr='+$G(%ARG("SHOW"))=.5'>
  CompReport("<m:out expr='%ARG("REPN")' />")
 </m:if>

 <m:if expr='$G(%ARG("SHOW"))=1'>
  parent.hd.location.replace("w4repback.jsp?JB="+GetJB()+"&REPSCR=1&MIN=<m:out expr='$G(%ARG("MIN"))' />")
 </m:if>
}

</script>
</head>

<body onLoad='OnLoad()' onMouseUp='ifrHide("MUST")'>

 <div align="center">

 <m:if expr='+$G(%ARG("SHOW"))=.5' >
  <m:exec expr='M ^[$$^W3MAIN]TMPSCR(JB,"ARG")=%ARG J PROG^W4REPSCR(JB)' />
  <div align="center">
   <span id="dat"></span><br>
   <input type="text" id="work" size="<m:out expr='$$^W4WORKSZ' />">
  </div>
 </m:if>

 <m:if expr='$G(%ARG("SHOW"))=1'>
   <m:exec expr='D SORT^W4REPSCR(%ARG("REPN"))' />
 </m:if>
 </div>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































