<html>
<!-- -------------------- w4grdlm.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' />

<m:exec expr='S:+$G(MSD)=0 MSD=$$GET^%W1PRM("MSD")' />
<m:exec expr='S EEFROM="W4GRDLM" D ^W3CSS D:$G(%ARG("MSD")) PUT^%W1PRM("MSD",%ARG("MSD"))' /> 

<script>

<%@ include file="w1proc.jsp" %>

function ClickGr(gr)
{
 GetId("gr").value=gr
 var prm="CjoalGr;"+gr
 var nm=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) N A S A="" I PRM S A=$$H2U^%L1FRM($G(@$$^W4GL("PARSUG")@(PRM))) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
 if ( nm == "<PUSTO>" ) nm=""
 GetId("nmgr").innerHTML=nm
}

function Submit()
{
   var prm="w4grdlm.Submit;"+GetVl("gr")+";<m:out expr='$G(%ARG("PIZUL"))' />"
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D SUBMIT^W4GRDLM(PRM) W 1' varName='PRM' varValue='prm' />
   Back()
} 

function Back()
{
   if (BackHref("HRFB")) return
   parent.location.replace("w4mitems.jsp?JB="+GetJB()+"&FIRST=1")
} 

function OnLoad()
{
 //ShowGroups()
}

</script>
</head>

<body onLoad='OnLoad()' >

 <div align="center">
 <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">
    <span style="color:white"><m:out expr='$$H2U^%L1FRM($$^W3MSDG(MSD))' /> : </span>
    <m:out expr='$$^%W1DICT($S($G(%ARG("PIZUL")):"PIZULGROUPDEFINITION",1:"DELIMITERGROUPDEFINITION"))' />
   </td>
  </tr> 
 </table>
</div>

 <m:exec expr='D ^W4GRDLM' />

</m:session>
</body>
</html>


















































































































































































