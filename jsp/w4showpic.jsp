<html>
<!-- -------------------- w4showpic.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W4CSS' />
<script>
function Print()
{
 self.print()
}

function Back()
{
  var prm='w1procg.BackHref;HRFDOC'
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

<body>

 <m:exec expr='D ^W4SHOPIC($G(%ARG("NOM")))' />

</body>
</m:session>
</html>


















































































































































































