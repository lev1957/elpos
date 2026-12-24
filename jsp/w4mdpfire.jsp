<html>
<!-- -------------------- w4mdpfire.jsp ---------------- -->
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
 var top=150
 var divprn=GetId("divprn")
 divprn.style.top=top+"px"
 divprn.style.left="37%"
 divprn.style.visibility="visible"
}

function LightLine(nom)
{
 document.getElementById('td'+nom).style.backgroundColor='yellow'
}

function NormalLine(nom)
{
 document.getElementById('td'+nom).style.backgroundColor='white'
}

function ClickPrn(port)
{
 GetId("mdpmsl").value=ParseTxt(port,"-",1,1)
}

function Submit()
{
   var prm="w4mdpmsl.Submit;"+GetVl("mdpmsl")
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) S @$$^W4PRM@("MDPFIRE")=PRM W 1' varName='PRM' varValue='prm' />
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
 <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">
    <span style="color:white"><m:out expr='$$H2U^%L1FRM($$^W3MSDG(MSD))' /> : </span>
    <m:out expr='$$^%W1DICT("FIREPRINTERSDEFINITION")' />
   </td>
  </tr> 
 </table>

<m:exec expr='D W4MDPFIR' />

</m:session>
</body>
</html>


















































































































































































