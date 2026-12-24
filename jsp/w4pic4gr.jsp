<html>
<!-- -------------------- w4pic4gr.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4PIC4GR")' />
</m:if>
<m:exec expr='D ^W3CSS,^W4CSS' />

<head>
<script>
<%@ include file="w1procg.jsp" %>

function ShowPictures(gr)
{
 var to="w4pic4gr1.jsp?JB="+GetJB()+"&GR="+gr
 CallIfr(to,"ifr",self,10,"80%","80%","10%","10%")
}

function Back()
{
 BackHref("HRFB")
}

function OnLoad()
{
}

</script>
</head>
<body onLoad="OnLoad()" onMouseDown="ifrHide('MUST','ifr')" >
 <div align="center">
  <m:exec expr='D ^%W1HD("PICTURES4GROUPS")' />
 </div>

 <m:exec expr='D ^W4PIC4GR' />


 <iframe name="cwindow" id="ifr" class="ifr"></iframe>

</body>
</m:session>
</html>

