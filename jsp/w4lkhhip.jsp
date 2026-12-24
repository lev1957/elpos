<html>
<!-- -------------------- w4lkhhip.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
  <m:setSessionId expr='$$^%W1SsID("W4LKHHIP")' />
</m:if>

<m:exec expr='D ^W3CSS,^W4CSS'  />

<script>
<%@ include file="w1procg.jsp" %>

var cnt=0
var sec=0 

function Submit()
{
 var to="w4lkhhip.jsp?JB="+GetJB()
 to=to+"&LKH1="+U2L(GetVl("lkhname"))
 to=to+"&ACCNT="+GetVl("accnt")
 to=to+"&TZ="+GetVl("tz")
 to=to+"&TEL="+GetVl("tel")

 self.location.replace(to)

}

function ClickLkh(lk)
{
  if ( typeof lk == "undefined" ) return
  var hrf=parent.location.href
  hrf=HrefWithoutPrmS(hrf,"&CODE")
  hrf=hrf+"&CODE="+lk
  parent.location.replace(hrf)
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
<body onLoad='OnLoad()'>
 <m:exec expr='D ^W4LKHHIP' />
</m:session>
</body>
</html>


















































































































































































