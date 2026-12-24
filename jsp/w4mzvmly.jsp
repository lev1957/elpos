<html>
<!-- -------------------- w4mzvmly.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS' />

<style>
 <m:exec expr='D ^W3CSM' />

 input[type=button] {
  padding:4px 10px;
  font-family:sans-serif;
  font-size:11pt;
  height:28px;
  font-weight:normal
 }
</style>

<%@ include file="w3dhtml.jsp" %>

<script>
<%@ include file="w1procg.jsp" %>
<%@ include file="w4proc.jsp" %>
<%@ include file="w4search.jsp" %>

function SearchText()
{
 BOSearch("","")
}

function ClickHzMh() 
{
 var hzmh=GetVl("hzmh")
var hrf=self.location.href
hrf=HrefWithoutPrmS(hrf,"&HZMH")
 hrf=hrf+"&HZMH="+hzmh
 self.location.replace(hrf)
}

function Print(Number)
{ 
 var to="w4mzvmly.jsp?JB="+GetJB()+"&SHOW=1&PRINT=1"
 self.location.replace(to)
}

function Back()
{
 BackHref("HRFB")
}

function OnLoad()
{
 <m:if expr='$G(%ARG("PRINT"))' >
  var divbut=GetId("divbut")
  divbut.style.visibility="hidden"
  self.print()
  setTimeout(function(){ Back() },4000)
  return
 </m:if>
}
</script>

</head>

<body onLoad="OnLoad()">

 <m:exec expr='D ^W4MZVMLY' />

</body>
</m:session>
</html>




















































































































































































