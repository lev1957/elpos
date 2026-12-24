<html>
<!-- -------------------- wlmshowls.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS' />

<script>
<%@ include file="w1procg.jsp" %>
<%@ include file="wlmproc.jsp" %>

function Click(n)
{
  //alert("n="+n)
  var prm="wlmshowls.Click;"+n
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$CLICK^WLMSHOWL(PRM)' varName='PRM' varValue='prm' />
  a=Trim(a)

  var to="wlmshow.jsp?JB="+GetJB()
  self.location.replace(to)
} 

</script>

</head>

<body>

 <m:exec expr='D ^WLMSHOWL' />

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
 <iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
</body>
</m:session>
</html>


















































































































































































