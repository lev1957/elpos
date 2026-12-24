<html>
<!-- -------------------- w4pics.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^W3CSS,^W4CSS'  />

<script>
<%@ include file="w1prcb.jsp" %>

function ShowPic(iddiv)
{
 var prm="w4pics.Onload"
 var flimg=<m:serverExec expr='S A=$$^W4PICS S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
 if ( flimg == "<PUSTO>" ) 
 {
   self.location.reload()
   return
 }

 //alert("flimg="+flimg)
 var div=GetId(iddiv)
 if (div)
 {
  div.innerHTML=flimg 
 }
 var proc='ShowPic("'+iddiv+'")'
 //alert("proc="+proc)
 setTimeout(proc,5000)
}

function OnLoad()
{
 <m:if expr='$$COLPIC^W4PICS<2'>
  ShowPic('div1')
 </m:if> 

 <m:if expr='$$COLPIC^W4PICS=2'>
  ShowPic('div1')
  ShowPic('div2')
 </m:if> 
}
</script>

</head>

<body id="body" onLoad="OnLoad()" style="background-color:<m:out expr='$G(@$$^W4PRM@("ZAG","BGPIC"),"black")' />" >

<m:if expr='$$COLPIC^W4PICS<2'>
 <div id="div1" style="position:absolute;top:0;width:100%;height:100%">
 </div>
</m:if>

<m:if expr='$$COLPIC^W4PICS=2'>
 <div id="div1" style="position:absolute;top:0;width:100%;height:50%">
 </div>

 <div id="div2" style="position:absolute;top:50%;width:100%;height:50%">
 </div>
</m:if>

</body>
</m:session>
</html>


















































































































































































