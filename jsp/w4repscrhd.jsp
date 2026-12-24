<html>
<!-- -------------------- w4repscrhd.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS' />

<script>

<%@ include file="w1proc.jsp" %>

function Back()
{
  var prm="w4repscrhd.Back"
  var a=<m:serverExec expr='K @$$^W4MAIN("TMPREP"),@$$^W4MAIN("TMPREPB") D KILL^%W1PRM("CURSORT") W 1' varName='PRM' varValue='prm' />
  parent.location.replace("w4repscr.jsp?JB="+GetJB())
} 

function OnLoad()
{
}

</script>
</head>

<body onLoad='OnLoad()' >

 <div align="center">
 <m:exec expr='D ^%W1HD($G(%ARG("REPN")),1)'/>

 <m:if expr='$G(%ARG("WAIT"))' >
  <table style="direction:<m:out expr='$$^%W1DIR' />;font-size:<m:out expr='$$^W3FSZ(14)' />"><tr><td><m:out expr='$$^%W1DICT("WAIT")' /></td></tr></table>
 </m:if>

 </div>
 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































