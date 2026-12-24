
<html>
<!-- ----------- w4chnmkbl.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W4CSS' />

<script>
<%@ include file="w1procg.jsp" %>

function Submit()
{
  var vl=GetVl("mkbl")
  vl=ParseTxt(vl,"_",2,22)
  if ( vl == "" ) return
  var prm="w4chnmkbl.Submit;"+vl
  //alert("prm="+prm)
  var a=<m:serverExec expr='N A S PRM=$$^W4PRMSRV(PRM) D SET^W4CHNMKB(PRM) W 1' varName='PRM' varValue='prm' />

  Back()
}

function Back()
{ 
 BackHref("HRFVW",parent)
}

function OnLoad()
{
} 

function OnUnload()
{ 
} 
</script>

</head>
<body onLoad='OnLoad()' onUnload="OnUnload()" >
<m:exec expr='D ^W4CHNMKB' />

</m:session>
</body>
</html>



