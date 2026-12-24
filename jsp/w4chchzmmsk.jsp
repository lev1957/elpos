<html>
<!-- -------------------- w4chchzmmsk.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS' />

<style>
 <m:exec expr='D ^W3CSM' />
</style>

<script>
<%@ include file="w1procg.jsp" %>
<%@ include file="w4proc.jsp" %>

function PTfr()
{ 
  //alert("parent.hrf="+parent.location.href)
  var wnd=parent.tfr
  //alert("wnd="+wnd)
  if ( wnd==null || wnd== undefined ) wnd=parent.parent.tfr
  if ( wnd==null || wnd== undefined ) wnd=parent.parent.parent.tfr
  return wnd
}

function Click(hzmmsk)
{
 var yes=confirm(Txt4Msg("AREYOUSURECHOICEORDER",hzmmsk))
 if ( !yes ) 
{
  var yes1=confirm(Txt4Msg("AREYOUWANTDELORDERFROMSHOW",hzmmsk))
  if ( ! yes1 ) return

  var yes2=confirm(Txt4Msg("AREYOUSURE",hzmmsk))
  if ( !yes2 ) return
  var prm="w4chchzmmsk.Submit-0;"+hzmmsk
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$DELSHOW^W4POSMSK(PRM)' varName='PRM' varValue='prm' />
  
 }
 var prm="w4chchzmmsk.Submit;"+hzmmsk
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$COPY^W4POSMSK(PRM)' varName='PRM' varValue='prm' />
 Back()
}

function Back()
{
 var hrf=parent.location.href
 var pwnd 
 if ( hrf.indexOf("w4menu.jsp") < 0 )
 {
   hrf=parent.parent.location.href; 
   pwnd=parent.parent
 }
 else { pwnd=parent }

 hrf=HrefWithoutPrmS(hrf,"&FIRST")
 pwnd.location.replace(hrf)

}

function OrdReview()
{
   var pord=POrd()
   pord.location.replace(OrdJsp())
}

</script>

</head>

<body height="100%" >

 <m:exec expr='D ^W4CHHZMS' />

</body>
</m:session>
</html>


















































































































































































