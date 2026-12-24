
<html>
<!-- ----------- w4yesno.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S EEFROM="W4YESNO" D CLEAR^W4SCASK D PUT^%W1PRM("VP","YESNO")' />

<m:exec expr='S EEFROM="W4YESNO" D ^%W1ARG,^W4CSS' />

<script>
 
<%@ include file="w1prcg.jsp" %>
<%@ include file="w4proc.jsp" %>
<%@ include file="w4procord.jsp" %>

function MsgI(Txt,Prm,Style,wd,hg,left,top,kind)
 {
  //alert("MsgI:Txt="+Txt)
  if ( POrd() !== null && POrd() !== undefined )
  {
   POrd().MsgI(Txt,Prm,Style,wd,hg,left,top,kind)
  }
 }


function ClickMenu(vl,cdnm)
{
  var prm="w4yesno.ClickMenu;"+vl+"::"+cdnm
  //alert("prm="+prm)
  var a=<m:serverExec expr='N A S PRM=$P(PRM,";",2,20) S A=$$SBM^W4SCASK(PRM) D RESTUR^W4SCASK W +$$GET^W4TMPANS("YESNO","SUBMIT?")' varName='PRM' varValue='prm' />
  //alert("a="+a)
  if ( a == '1' )
   {
    <m:out expr='$G(%ARG("YES"))' />
    return 
   }

  <m:out expr='$G(%ARG("NO"))' />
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



