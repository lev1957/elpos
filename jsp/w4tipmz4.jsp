<html>
<!-- -------------------- w4tipmz4.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS,^W4CSS'  />

<script> 
<%@ include file="w1prcb.jsp" %>
function Close()
{
  //alert("Close.hrf="+parent.location.href) 
  GetId("ifr",parent).style.visibility="hidden"
}
</script>

</head>

<body>

 <m:exec expr='D ^W4TIPMZ4(%ARG("MLZ"))' />

</body>
</m:session>
</html>


















































































































































































