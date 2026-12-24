<html>
<!-- -------------------- w5showpic.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<m:exec expr='D ^%W1ARG,^W3CSS' />

<style>
body {
 background-color:white;
     }
</style>

<script>
function Print()
{
 self.print()
}

function Back()
{
  var prm='w1procg.BackHref;HRFBP'
  var WIN=self
  var hrf=<m:serverExec expr='S HRF=$$^W4PRMSRV(PRM) W $$GET^%W1PRM(HRF) D KILL^%W1PRM(HRF)' varName='PRM' varValue='prm' />
  hrf=unescape(hrf)
  //alert("hrf="+hrf)

  if (hrf.indexOf("UNDEF") == -1 && hrf !== '')
   {
    WIN.location.href=hrf;
    return true;
   } 

   return false;


}

</script>
</head>

<body >

 <m:exec expr='D ^W5SHOPIC($G(%ARG("CD")))' />

</body>
</m:session>
</html>


















































































































































































