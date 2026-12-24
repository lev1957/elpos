<html>
<!-- -------------------- w4biolst.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<m:exec expr='D ^W3CSS,^W4CSS'  />
<%@ include file="w1jbarg.jsp" %>

<script>
<%@ include file="w1prcg.jsp" %>

function Delete(ov)
{
 var res=confirm(Txt4Msg("AREYOUSUREWANTDELWORKER",ov))
 if (res) 
 {
  var prm="w4biolst.Delete;"+ov
  var a=<m:serverExec expr='S OV=$$^W4PRMSRV(PRM) W $$ADDWORK^W4BIO(OV,1)' varName='PRM' varValue='prm' />
  a=Trim(a)
  a=a.replace(/<!>/g,"")
  MsgA(a)
 }
 self.location.reload()
}

function Print()
{
 ClearFromButtons()
 self.print()
 Back()
}

function Back()
{
 BackHref("HRFB")
}
</script>
</head>

<body>

<table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">
    <m:out expr='$$H2U^%L1FRM($$^W3MSDG(+$G(MSD)))' /> : 
    <m:out expr='$$^%W1DICT("BIOWORKERSLIST")' />
   </td>
  </tr> 
</table>

<dev align="center" dir="<m:out expr='$$^%W1DIR' />" >
 <m:exec expr='D ^W4BIOLST' />
</dev>

</body>
</m:session>
</html>


















































































































































































