<html>
<!-- -------------------- w4repscrbd.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS' />

<script>

<%@ include file="w1procg.jsp" %>
<%@ include file="w4procl.jsp" %>

function OnLoad()
{
 <m:if expr='$G(%ARG("SHOW"))=0'>
  var hrf=parent.location.href
  var to="w4repscrbd.jsp?"+ParseTxt(hrf,"?",2,2)
  //alert("to="+to)
  self.location.replace(to)
 </m:if>

 <m:if expr='($G(%ARG("SHOW"))=0)=0'>
  parent.hd.location.replace("w4repback.jsp?JB="+GetJB()+"&REPSCR=1")
 </m:if>
}

</script>
</head>

<body onLoad='OnLoad()' onMouseUp='ifrHide("MUST")'>

 <div align="center">
  <m:if expr='+$$GET^%W1PRM("CURSORT")=0' >
   <m:exec expr='D PROG^W4REPSCR($G(%ARG("REPN")))' />
  </m:if>

 <m:if expr='($G(%ARG("SHOW"))=0)=0'>
  <m:if expr='+$$GET^%W1PRM("CURSORT")' >
   <m:exec expr='D SORT^W4REPSCR($G(%ARG("REPN")))' />
  </m:if>
 </m:if>
 </div>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































