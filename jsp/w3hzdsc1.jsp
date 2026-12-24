<html>
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<!-- --------------- w3hzdsc.jsp ------------------ -->
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

 <m:exec expr='K W3CSS' />
<m:if expr='$G(%ARG("CD"))'>
 <m:exec expr='S W3CSS("NOBODY")=1' />
</m:if>
<m:exec expr="D ^W3CSS" />

<script>

function BodyLoad()
{
 <m:if expr='$G(%ARG("CD"))' >
  var tdd=document.getElementById("dscid")
  if (tdd===null) return; 
  tdd.innerHTML"<m:out expr='$$DESC1^W3HZPRT(%ARG("CD"))' />"
 </m:if>
 self.window.scrollTo(0,10)
} 
</script>
</head>

<m:if expr='$G(%ARG("CD"))'>
 <body class="bgtblord" onLoad="BodyLoad()">
</m:if>

<m:if expr='$G(%ARG("CD"))=""'>
 <body>
</m:if>

<m:if expr='$G(%ARG("CD"))'>
 <div align="center">
 <table>
  <tr>
    <td id="dscid" name="dscname">
    </td>
  </tr>
 </table>
 </div>
</m:if>
</m:session>
</body>
</html>
