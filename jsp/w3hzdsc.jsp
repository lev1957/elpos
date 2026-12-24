<html>
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<!-- --------------- w3hzdsc.jsp ------------------ -->
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

 <m:exec expr='K W3CSS' />
 <m:exec expr='S W3CSS("NOBODY")=1 D ^W3CSS' />

<script>
function BodyLoad()
{
 self.window.scrollTo(0,10)
} 
</script>
</head>

<m:if expr='$G(%ARG("CD"))'>
 <body class="bgdesc" onLoad="BodyLoad()"> <!-- was bgtblord -->
</m:if>

<m:if expr='$G(%ARG("CD"))=""'>
 <body class='bodybg'>
</m:if>

<m:if expr='$G(%ARG("CD"))'>
 <div align="<m:out expr='$S($$^%W1DIR="RTL":"right",1:"left")' />" >
 <span dir="<m:out expr='$$^%W1DIR' />" >
  <m:out expr='$$DESC1^W3HZPRT(%ARG("CD"))' />
 </span>

</m:if>
</m:session>
</body>
</html>
