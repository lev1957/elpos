<html>
<head>
<!-- ---------------- W3PHRCMN --------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr="D ^%W1ARG" />

<m:exec expr="D ^W3CSS" />
<script>

<%@ include file="w1tbl.jsp" %>
<%@ include file="w1procg.jsp" %>

function Vsv(prm)
{
 parent.ShowPts(GetJB(),prm)
}

function OnLoad()
{
  var scrY=getCookie("SYIS"+GetJB());
  setCookie("SYIS"+GetJB(),0,1);
  if (scrY==null) scrY=0;
  if (scrY==undefined) scrY=0;
  if (scrY=="") scrY=0;
  scrollTo(1,scrY)
}
</script>
</head>

<body onLoad="OnLoad()">
<m:exec expr='D ^W3PHRCMN' />
</m:session>
</body>
</html>




