<html>
<!-- -------------------- w4spkmharh.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4SPKMH")' />
</m:if>

<m:exec expr='S EEFROM="W4SPKMH" D ^%W1ARG,^W3CSS' /> 

<script>

<%@ include file="w1procg.jsp" %>

function Show()
{
  //AskSave(false)
  var to=self.location.href
  to=HrefWithoutPrmS(to,"&DAT")
  to=to+"&DAT="+GetVl("dat")
  //alert("to="+to)
  self.location.replace(to) 
}

function Print()
{
 GetId("divbut").style.visibility="collapse" //"hidden"
 self.print()
 setTimeout(function(){Back()},8000)
}

function Back()
{
 <m:if expr='$G(%ARG("WIN"))="IFR"' >
 parent.ifrHide('MUST')
 return
 </m:if>

 BackHref("HRFSP",self)
}

</script>
</head>

<body style="background-color:white;color:black">

 <m:exec expr='D ^W4SPKMHA' />

</body>
</m:session>
</html>


















































































































































































