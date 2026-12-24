
<html>
<!-- ----------- w4multy.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D CLEAR^W4SCASK D PUT^%W1PRM("VP","MULTY") D ^%W1ARG,^W4CSS' />

<script>
<%@ include file="w1prcg.jsp" %>
<%@ include file="w4proc.jsp" %>
<%@ include file="w4procord.jsp" %>

function ClickMenu(vl,cdnm)
{
  var prm="w4multy.ClickMenu;"+vl+"::"+cdnm
  //alert("w4multy.ClickMenu.prm="+prm)
  var a=<m:serverExec expr='N A S PRM=$P(PRM,";",2,20) S A=$$SBM^W4SCASK(PRM) W +$$GET^W4TMPANS("MULTY","MULTYLINE")' varName='PRM' varValue='prm' />
  //alert("w4multy.ClickMenu.a="+a)

  if ( a == '1' )
  {
    MultyRow('<m:out expr='$G(%ARG("NS"))_";1"' />')
  }

  if ( a == '2' )
  {
    MultyRow('<m:out expr='$G(%ARG("NS"))_";0"' />')
  }

  if ( a == '0' )
  {
    Cnc()
  }

}

function Cnc()
{
 RestView()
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
<m:exec expr='D ^W4SCASK' />

</m:session>
</body>
</html>



