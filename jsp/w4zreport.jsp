<html>
<!-- -------------------- w4zreport.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS' />

<%@ include file="w3dhtml.jsp" %>
<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="w3calc.jsp" %>

var cnt=0
var cnt1=0 
var sec=0 

function Back()
{
  parent.ifrHide("MUST")
}

function ShowZ(link)
{
   var to="w4copyzrep.jsp?JB="+GetJB()+"&DAT="+link+"&SHOW=1&FIRST=1&OPT=ZMANY&NOBODY=1"
   CallIfr(to,"ifr",self,10,"60%","90%")
}

function OnLoad()
{
 <m:if expr='($G(%ARG("SHOW"))=0)=0'>
  parent.hd.location.replace("w4repback.jsp?JB="+GetJB())
 </m:if>
}

</script>
</head>

<body onLoad='OnLoad()' onMouseDown="ifrHide('MUST')" >

 <div align="center">
  <m:exec expr='D ^W4Z($G(MEDAT),$G(ADDAT))' />
 </div>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































