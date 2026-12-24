<html>
<head>
<title>Create & update Item Tree </title>
<!-- ---------------- W4EZMPRT --------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr="D ^%W1ARG,^W3CSS" />
<script>
<%@ include file="w1procg.jsp" %>
<%@ include file="w1tbl.jsp" %>

function ShowItemCard(prt)
{
  var to="w4mlprt.jsp?JB="+GetJB()+"&CODE="+prt+"&FIRST=1&BACK=1"
  CallIfr(to,"ifr",parent,10,"96%","96%")
}

</script>
</head>

<body>
<m:exec expr='D ^W4EZMPRT' />
</m:session>
</body>
</html>





