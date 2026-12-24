<html>
<!-- -------------------- w4mdpmsl.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' />

<m:exec expr='S:+$G(MSD)=0 MSD=$$GET^%W1PRM("MSD")' />
<m:exec expr='S EEFROM="W4MDPMSL" D ^W3CSS D:$G(%ARG("MSD")) PUT^%W1PRM("MSD",%ARG("MSD"))' /> 

<script>

<%@ include file="w1proc.jsp" %>

function ShowPrinters()
{ 
 var to=""
 var top=<m:out expr='$$^W4KF(150)' />
 var divprn=GetId("divprn")
 divprn.style.top=top+"px"
 divprn.style.left="37%"
 divprn.style.width="37%"
 divprn.style.visibility="visible"
}

function LightLine(nom)
{
 document.getElementById('td'+nom).style.textDecoration='underline'
}

function NormalLine(nom)
{
 document.getElementById('td'+nom).style.textDecoration=''
}

function ClickPrn(port)
{
 GetId("mdpmsl").value=ParseTxt(port,"-",1,1)
}

function Submit()
{
   var sug="0"
   <m:if expr='$G(%ARG("INTERNET"))' >
    sug="1"
   </m:if>

   <m:if expr='$G(%ARG("BCPRINT"))' >
    sug="2"
   </m:if>

   var prm="w4mdpmsl.Submit;"+GetVl("mdpmsl")+";"+sug
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SETMDP^W4MDPMSL(PRM)' varName='PRM' varValue='prm' />
   Back()
} 

function Back()
{
   if (BackHref("HRFB")) return
   parent.location.replace("w4bo.jsp?JB="+GetJB()+"&MSD=<m:out expr='$G(MSD)' />")
} 

function OnLoad()
{
 ShowPrinters()
}

</script>
</head>

<body onLoad='OnLoad()' >

 <div align="center">
 <m:exec expr='D ^%W1HD($$KOT^W4MDPMSL)' />

 <m:exec expr='D DEF^W4MDPMSL' />

<div id="divprn" style="width:250px;height:400px;visibility:hidden;position:absolute;background-color:lightyellow;color:black;border:1px solid black;overflow:auto">
 <m:exec expr='D DEV^W4PRNLST' />
</div> 

</m:session>
</body>
</html>


















































































































































































