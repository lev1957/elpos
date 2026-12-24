<html>
<!-- -------------------- w4mtreport.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<style>
table { cellpadding: 1px }
</style>

<m:exec expr='D ^%W1ARG,^W3CSS' />

<%@ include file="w3dhtml.jsp" %>

<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="w3calc.jsp" %>

var cnt=0
var cnt1=0 
var sec=0 

function OnLoad()
{
}

</script>
</head>

<body onLoad='OnLoad()' >

 <m:if expr='$G(%ARG("SHOW"))=1' >
 <div align="center" dir="<m:out expr='$$^%W1DIR' />" >
  <div id="hd">
   <span style="font-size:<m:out expr='$$^W3FSZ(20)' />">
    <m:out expr='$$^%W1DICT("WAIT")' />
   <span>
  </div>

  <m:exec expr='D ^W4MTREP' />
 </div>
 </m:if>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































