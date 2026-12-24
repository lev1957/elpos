<html>
<!-- -------------------- w4zopndelreport.jsp ---------------- -->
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

function ShowZ(link,el)
{
   CurrentBorder(el)
   var to="w4copyzrep.jsp?JB="+GetJB()+"&DAT="+link+"&SHOW=1&FIRST=1&OPT=ZMANY&NOBODY=1"
   CallIfr(to,"ifr",self,10,"60%","90%")
}

function ShowOrd(ord,el)
{
  CurrentBorder(el)
  var to="w4ordvw.jsp?JB="+GetJB()+"&ORD="+ord+"&VIEW=1&FIRST=1"
  CallIfr(to,"ifr",self,10,"90%","90%","5%","5%")
}

function OnLoad()
{
}

</script>
</head>

<body onLoad='OnLoad()' onMouseDown="ifrHide('MUST')" >

 <div align="center">
  <m:exec expr='D ^W4ZOPND($G(MEDAT),$G(ADDAT))' />
 </div>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































