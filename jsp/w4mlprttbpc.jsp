<html>
<!-- -------------------- w4mlprttbpc.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W3PRTPC")' />
</m:if>

<m:exec expr='D ^%W1ARG,^W3CSS' /> 

<script>

<%@ include file="w1procg.jsp" %>

function ChangeDep()
{
 var depsel=GetId("depsel")
 var dep=depsel.options[depsel.selectedIndex].value
 var prm="w4mlprttbpc.ChangeDep;"+dep
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$GRDEP^W4MLPRPC(PRM)' varName='PRM' varValue='prm' />
 /*
 a=Trim(a)
 GetId("grsel").innerHTML=a
 */
 ShowPrt('1')
}

function ShowPrt(Chng)
{
  if ( typeof Chng == 'undefined' ) Chng = ""
  //AskSave(false)
  var dep=GetVl("depsel")
  var VL=GetVl("grsel")
  if ( Chng == '1' ) VL=-1
  var to=HrefWithoutFirst(self)
  to=HrefWithoutPrmS(to,"&DEP")
  to=HrefWithoutPrmS(to,"&CDKV")
  to=to+"&DEP="+dep
  to=to+"&CDKV="+VL
  //alert("to="+to)
  self.location.replace(to) 
}

function Print()
{
 GetId("divbut").style.visibility="collapse" //"hidden"
 self.print()
 setTimeout(function(){Back()},20000)
}

function Back()
{
 <m:if expr='$G(%ARG("BACK"))="SF"'>
 self.close() 
 return
 </m:if>
 BackHref("HRFBACK",self)
}

</script>
</head>

<body style="background-color:white;color:black">

 <m:exec expr='D ^W4MLPRPC' />

</body>
</m:session>
</html>


















































































































































































