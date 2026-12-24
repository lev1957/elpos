<html>
<!-- -------------------- w4lkmhsl.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS' />

<script>

<%@ include file="w1procg.jsp" %>

var cnt=0
var cnt1=0 
var sec=0 

function Print()
{
  self.print()
}

function Back()
{
  parent.ifrHide('MUST')
}

function OnLoad()
{
}

</script>
</head>

<body onLoad='OnLoad()' >
 <div align="center">
  <m:exec expr='D ^W4LKMHSL' />
 </div>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































