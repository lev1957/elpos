
<html>
<!-- ----------- w4addchn.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S EEFROM="W4ADDCHN" D CLEAR^W4SCASK D PUT^%W1PRM("VP","ADDCHN")' />

<m:exec expr='S EEFROM="W4ADDCHN" D ^%W1ARG,^W4CSS' />

<script>
<%@ include file="w1procg.jsp" %>
<%@ include file="w4digit.jsp" %>
<%@ include file="w4proc.jsp" %>
<%@ include file="w4procord.jsp" %>

function MsgI(Txt,Prm,Style,wd,hg,left,top,kind)
{
  var win=MsgIWin()
  var id="ifrmsg"
  MsgIfr(win,id,Txt,Prm,Style,wd,hg,left,top,kind)
}

function ClickMenu(vl,cdnm)
{
  var prm="w4addchn.ClickMenu;"+vl+"::"+cdnm
  //alert("prm="+prm)
  var a=<m:serverExec expr='N A S PRM=$P(PRM,";",2,20) S A=$$SBM^W4SCASK(PRM) W +$$GET^W4TMPANS("ADDCHN","COMMENTEXIST")' varName='PRM' varValue='prm' />
  //alert("a="+a)
  if ( a == '1' )
   {
    return 
   }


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



