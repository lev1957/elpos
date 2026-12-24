<html>
<!-- -------------------- w4tmprepreportbd.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS' />

<script>

<%@ include file="w1procg.jsp" %>

function OnLoad()
{
 <m:if expr='$G(%ARG("SHOW"))=0'>
  var hrf=parent.location.href
  var to="wtbreportbd.jsp?"+ParseTxt(hrf,"?",2,2)
  //alert("to="+to)
  self.location.replace(to)
 </m:if>

 <m:if expr='($G(%ARG("SHOW"))=0)=0'>
  //alert("OnLoad: hd")
  parent.hd.location.replace("w4repback.jsp?JB="+GetJB()+"&REPSCR=1")
 </m:if>
}

</script>
</head>

<body onLoad='OnLoad()'>
 <m:exec expr='D ^W4TMPREP' />
 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































