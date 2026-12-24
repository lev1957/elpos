<html>
<head>
<title>Create & update "district - streets" table</title>
<!-- ---------------- W3AZSIDK --------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr="D ^%W1ARG" />
<m:if expr="$G(MSD)" >
  <m:exec expr='D PUT^%W1PRM("MSD",$G(%ARG("MSD")))' />
</m:if>

<m:exec expr="D ^W3CSS" />
<script>

<%@ include file="w1tbl.jsp" %>
<%@ include file="w1procg.jsp" %>

function OnBlur(inpid)
{
  var vl=GetVl(inpid)
  var prm=inpid+";"+vl
  var a=<m:serverExec expr='D SETHOME^W3AZSIDK(PRM) W 1' varName='PRM' varValue='prm' />
}

function Vsv(prm)
{
 parent.ShowAzs(<m:out expr='+$G(JB)' />,prm)
}

function OnLoad()
{
  <m:if expr='$G(%ARG("SHOW"))=0' >
   return
  </m:if>

  var scrY=getCookie("SYIS<m:out expr="$G(JB)" />");
  setCookie("SYIS<m:out expr='$G(JB)' />",0,1);
  if (scrY==null) scrY=0;
  if (scrY==undefined) scrY=0;
  if (scrY=="") scrY=0;
  scrollTo(1,scrY)

  var hrf=self.location.href
  //alert("href="+hrf)
  var to="w3azsstr.jsp?"+ParseTxt(hrf,"?",2,2)
  var ifrstr=parent.GetIfrStr()
  //alert("W3AZSIDK-ONLOAD:to="+to)
  ifrstr.src=to
  
}
</script>
</head>

<body onLoad="OnLoad()">
<m:exec expr='D ^W3AZSIDK' />
</m:session>
</body>
</html>




