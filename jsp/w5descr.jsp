<html>
<!-- -------------------- w5descr.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS' />

<style>
body {
 background-color:white;
     }
</style>

<script>
<%@ include file="w1procg.jsp" %>
function Print()
{
 self.print()
}

function GetPrt()
{
  var a="<m:out expr='$G(%ARG("CD"))' />"
  return a 
}

function Back()
{
  var prm='w1procg.Back;HRFBP'
  var WIN=self
  var hrf=<m:serverExec expr='S HRF=$$^W4PRMSRV(PRM) W $$GET^%W1PRM(HRF) D KILL^%W1PRM(HRF)' varName='PRM' varValue='prm' />
  hrf=unescape(hrf)

  if (hrf.indexOf("UNDEF") == -1 && hrf !== '')
   {
    WIN.location.href=hrf;
    return true;
   } 

   return false;


}

</script>
</head>

<body>

 <m:exec expr='D ^W5DESCR($G(%ARG("CD")))' />

</body>
</m:session>
</html>


















































































































































































