<html>
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<!-- ----------------------- w4smallhd.jsp ----------------- -->
<m:exec expr='S EEFROM="W4SMALLHD" D ^%W1ARG,^W4CSS' /> 

<script>

<%@ include file="w1procg.jsp" %>
<%@ include file="w4proc.jsp" %>


function Plus(zn)
{
 var prm="w4smallhd.Plus;"+zn+"1"
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) S A=$$QN^W4SMALHD(PRM) S:A="" A="PUSTO" W A' varName='PRM' varValue='prm' />
 //alert("a="+a)
 if ( a == "PUSTO" ) return

 var cd=ParseTxt(a,";",1,1)
 var qnq=ParseTxt(a,";",2,2)

 var ptfr=parent.tfr

 <m:if expr='$$^W4AIN'> 
  ptfr=parent.tfr.tfr
 </m:if>

 ptfr.GetId("qnp"+cd).innerHTML=qnq
}

function Comment()
{
 var prm="w4smallhd.Comment;"
 var stid=<m:serverExec expr='N A D PUT^%W1PRM("SMALLHD",1) S A=$P($$LASTST^W4SMALHD,";") W A' varName='PRM' varValue='prm' />
 //alert("stid="+stid)
 if ( stid == "NOK" ) return

 self.location.replace("w4menuhd.jsp?JB="+GetJB())

 
 EditComment(stid)
}

function OnLoad()
{
}

</script>
</head>

<body class="hdord" onLoad="OnLoad()" >

<div style="position:absolute;top:0;left:0;padding:0px;width:100%;height:100%">
 <m:exec expr='D ^W4SMALHD' />
</div>

</m:session>
</body>
</html>




