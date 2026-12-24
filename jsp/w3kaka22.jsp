<!-- -------------------- w3kaka2.jsp ---------------- -->
<html>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<head>
<script>
<%@ include file="w1proc.jsp" %>

function Reload()
{
  Beep(1000)
  setTimeout("Reload()",3000)
}

function OnLoad()
{
}

</script>
</head>

<body >
<button onClick="Reload()" >Start</button>
</body>
</m:session>


