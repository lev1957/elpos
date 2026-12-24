<html>
<!-- ----------- w3cust.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<script>
<%@ include file="w1procg.jsp" %>
function BodyLoad()
{
 
}
function ClickCust(sh)
{
  var lkhid=document.getElementById("tdid"+sh)
  //alert("lkhid="+lkhid+"  sh="+sh)
  if (lkhid===null) return;
  if (lkhid===undefined) return;
  var lkhName=lkhid.innerHTML
  lkhName=ParseTxt(lkhName,">",2,2)
  lkhName=ParseTxt(lkhName,"<",1,1)
  var cust=parent.document.getElementById("custid") 
  //alert("cust="+cust+"  lkhName="+lkhName)
  if (cust==null) return;
  if (cust==undefined) return;
  cust.value=sh+" "+lkhName
  
  parent.ifrHide("MUST")
}
</script>

</head>
<body>
<script>
 //alert("JB=<m:out expr='$G(%ARG("JB"))' /> LKH=<m:out expr='$G(%ARG("LKH"))' /> CNT=<m:out expr='$G(%ARG("CNT"))' />")
</script>
<m:exec expr='D ^W3CUST' />

</m:session>
</body>
</html>


