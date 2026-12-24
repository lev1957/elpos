<html>
<!-- -------------------- w4showrcpt.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<m:if expr='+$G(JB)=0' >
 <m:setSessionId expr='$$^%W1SsID("W4TVGET")' />
</m:if>

<%@ include file="w4boncss.jsp" %>

<script>

<%@ include file="w1prcb.jsp" %>

function CloseImg()
{
 <m:if expr='$G(%ARG("OPNWND"))'>
  self.close()
  return
 </m:if>

  BackHref("HRFR")
}

function OnLoad()
{
}
</script>

</head>

<body>
 <div id="divhd" align="center" dir="<m:out expr='$$^%W1DIR' />" class="btnclose" style="top:3%" >
  <button style="width:100%;font-size:<m:out expr='$$^W3FSZ(16)' />;color:red" <m:out expr='$$^W4TOUCH' />="CloseImg()" ><m:out expr='$$^%W1DICT("CLOSE")' /></button>
 </div>

 <div style="position:absolute;left:10%;top:10%;width:80%;height:80%">
  <img src="<m:out expr='$$^W4RCPIMG($G(%ARG("CD")))' />"  style="width:100%;height:100%" >
 </div>

 <div id="divhd" align="center" dir="<m:out expr='$$^%W1DIR' />" class="btnclose" style="top:93%" >
  <button style="width:100%;font-size:<m:out expr='$$^W3FSZ(16)' />;color:red" <m:out expr='$$^W4TOUCH' />="CloseImg()" ><m:out expr='$$^%W1DICT("CLOSE")' /></button>
 </div>
</body>
</m:session>
</html>


















































































































































































