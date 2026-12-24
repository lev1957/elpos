<!-- -------------------- w3kaka6.jsp ---------------- -->
<html>
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<style>
 <%@ include file="w3.css" %>
</style>

<title>W3.CSS</title>
<meta name="viewport" content="width=device-width, initial-scale=1">
<head>
<%@ include file="w4msgastyle.jsp" %>

<script>
 <%@ include file="w1prcg.jsp" %>
 <%@ include file="w4msgaproc.jsp" %>

</script>
</head>

<body >
  <h2>W3.CSS Modal</h2>
  <button class="w3-button" onclick="alert('bdika')">Alert</button>
  <button onclick="msgaShow('ALREADYDELETED','167')" class="w3-button">Open Modal</button>

<%@ include file="w4msgadiv.jsp" %>

</m:session>
</body>
</html>

