<html>
<!-- ----------- w3rest.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<script>
<%@ include file="w1procg.jsp" %>

function BodyLoad()
{
 
}
function ClickRest(rs)
{
  var code=parent.document.getElementById("CODE") 
  if (code==null) return;
  if (code==undefined) return;
  code.value=rs
  
  parent.CheckCode(code)
  parent.ifrHide("MUST")
}
</script>

</head>
<body>
<m:exec expr='D ^%W1ARG,^W3REST' />

</m:session>
</body>
</html>


