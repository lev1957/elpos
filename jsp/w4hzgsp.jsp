<html>
<head>
<!-- ---------------- W4HZGSP --------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr="D ^%W1ARG" />
<m:if expr='+$G(%ARG("JB"))=0' >
  <m:setSessionId expr='$$^%W1SsID("W4HZGSP")' />
</m:if>
<m:exec expr="D ^W3CSS" />

<script>
<%@ include file="w1procg.jsp" %>

function Print()
{
 GetId("divbut").style.visibility="hidden"
 GetId("trth").style.color="black"
 GetId("trth").style.backgroundColor="white"
 self.print()
 setTimeout(function(){Back()},PRINTDELAY)
}

function OpenSuppl(spk)
{
 setCookie("CURSUPPL"+GetJB(),spk)
 SaveScrollY(self,"CURSUPPL")

 var hrf=HrefWithoutFirst(self)
 PutHrf("HRFBMLT-S",hrf)
 var to="w4spktb.jsp?JB="+GetJB()+"&W4LKH=1&FIRST=1&CODE="+spk

 self.location.replace(to)
}

function Back()
{
 <m:if expr='$G(%ARG("FNDLK"))' >
 parent.Hide()
 return
 </m:if>

 BackHref("HRFHB")
}

function OnLoad()
{
 SetScrollY("CURSUPPL")
 var spk=getCookie("CURSUPPL"+GetJB())
 if ( spk !== null && spk !== undefined )
 {
   GetId("spk"+spk).style.border="2px brown solid"
 }
}

</script>
</head>

<body onLoad="OnLoad()" >
<m:exec expr='D ^W4HZGSPK' />
</m:session>
</body>
</html>




