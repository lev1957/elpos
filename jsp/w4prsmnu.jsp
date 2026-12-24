
<html>
<!--  ----------- w4prsmnu.jsp ------------- -->      
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<title>Back office</title>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG K:$G(%ARG("NEW")) JB,%ARG("JB")' />
<m:if expr='+$G(JB)=0' >
 <m:setSessionId expr='$$^%W1SsID("W4BO")' />
</m:if>

<m:exec expr='D PUT^%W1PRM("PRSNLMENU",1) D ^%W1ARG,^W3CSS,^W4CSS S MSD=$G(%ARG("MSD")) D:MSD PUT^%W1PRM("MSD",MSD) S MSD=$$GETP^%W1PRM("MSD")' />

<script>

<%@ include file="w1procg.jsp" %>


function Back()
{
 var prm="w4prsmnu"
 var a=<m:serverExec expr='D KILL^%W1PRM("PRSNLMENU"),KILL^%W1PRM("CURMENU") D CLRSTACK^W4STACK(1) W 1' varName='PRM' varValue='prm' />

 <m:if expr='+$$GETP^%W1PRM("MNL")>0'>
  <m:if expr='+$$USPRSNL^W4BO'>
   var to="w4main.jsp?JB="+GetJB()+"&MSD=<m:out expr='+$$GETP^%W1PRM("MSD")'/>&NEW=1"
  </m:if>
  <m:if expr='+$$USPRSNL^W4BO=0'>
   var to="w4bo.jsp?JB="+GetJB()+"&MSD=<m:out expr='+$$GETP^%W1PRM("MSD")'/>&LNG=<m:out expr='$$^%W1LNG' />"
  </m:if>
  self.location.replace(to)
  return
 </m:if>

 if (BackHref("HRFPRS!")) return

 var to="w4bo.jsp?JB="+GetJB()+"&FIRST=1"
 self.location.replace(to)
}

function OnClickMenu(i,fl,proc)
{
 var hrf=HrefWithoutFirst(self)
 var prm=i
 var a=<m:serverExec expr='D PUT^%W1PRM("PRSNLCUR",PRM) W 1' varName='PRM' varValue='prm' />
 var to=fl+"?JB="+GetJB()+"&PRSNLPROC="+proc
 //alert("to="+to)
 self.location.replace(to)
}

function OnLoad()
{
 <m:if expr='$$GETP^%W1PRM("PRSNLBO")'>
  var prm="w4prsmnu.OnLoad"
  var a=<m:serverExec expr='N A S A=$$GET^W4STACK("HRFPRS",1) D:$L(A)<5 KILL^%W1PRM("PRSNLBO") S:$L(A)<5 A=0 W A' varName='PRM' varValue='prm' /> 
  //alert("a="+a)

  <m:if expr='$G(%ARG("FIRST"))'>
   var hrf=self.location.href
   hrf=HrefWithoutPrmS(hrf,"&FIRST")
   self.location.replace(hrf)
   return
  </m:if>

  /*
  if ( a == '0' )
  {
   MsgA("NOTFOUND")
   Back()
   return
  }
  */
 </m:if>
}


</script>

</head>

<body onLoad="OnLoad()"
 <m:if expr='$$GETP^%W1PRM("PRSNLBO")'>
  style="visibility:hidden"
 </m:if>
>
<div align="center" dir="<m:out expr='$$^%W1DIR' />" >
 <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">
    <m:out expr='$$H2U^%L1FRM($$^W3MSDG(MSD))' /> : 
    <m:out expr='$$^%W1DICT("PERSONALAREA")' />
   </td>
  </tr> 
 </table>

 <m:exec expr='D ^W4PRSMNU(0)' />
</div>
</m:session>

</body> 
</html>


















































































