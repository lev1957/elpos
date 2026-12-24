<html>
<!-- -------------------- w4supplordlist.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' />
<m:exec expr='D ^W3CSS' />

<script>
<%@ include file="w1procg.jsp" %>

function Choice(ord)
{
 var sso=getCookie("SSO"+GetJB())
 if ( sso !== null && sso !== undefined )
 {
   if ( sso=='1' ) return
 }

 GetId("order",parent).value=ord
 Back()
}

var oldn=""

function Back()
{
  setCookie("SSO"+GetJB(),"",0)
  parent.ifrHide('MUST','ifrord')
}

function OnLoad()
{
  setCookie("SSO"+GetJB(),"",0)
}
</script>
</head>

<body onLoad="OnLoad()" >
  <m:exec expr='D ^W4SPORLS($G(%ARG("SPK")),$G(%ARG("DAT")))' />
  <br />
 </div>

</m:session>
</body>
</html>


