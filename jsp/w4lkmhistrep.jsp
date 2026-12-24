<html>
<!-- -------------------- w4lkmhistrep.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS' />

<script>

<%@ include file="w1proc.jsp" %>

var cnt=0
var cnt1=0 
var sec=0 

function ShowCustList(DT,NP)
{
  var to="w4lkmhsl.jsp?JB="+GetJB()+"&DT="+DT+"&NP="+NP
  CallIfr(to,"ifr","",10,"90%","90%","5%","5%")
}

function OnLoad()
{
 <m:if expr='$G(%ARG("PRINT"))' >
  self.print() 
 </m:if>
}

</script>
</head>

<body onLoad='OnLoad()' >
 <div align="center">
  <m:exec expr='D ^W4LKMHST' />
 </div>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































