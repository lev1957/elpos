<html>
<!-- -------------------- w4tmprepbd.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS' />

<%@ include file="w3dhtml.jsp" %>

<script>

<%@ include file="w1procg.jsp" %>
<%@ include file="w3calc.jsp" %>

function ShowOrd(ord)
{
  var to="w4ordvw.jsp?JB="+GetJB()+"&ORD="+ord+"&VIEW=1&FIRST=1"
  CallIfr(to,"ifr",self,10,"96%","90%","2%","5%")
}

function OnLoad()
{
 <m:if expr='($G(%ARG("SHOW"))=0)=0'>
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


















































































































































































