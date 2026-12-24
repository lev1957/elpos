
<html>
<!-- ----------- w4fire.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:if expr='$G(%ARG("FIRST"))' >
 <m:exec expr='S EEFROM="W4FIRE" D CRTMPMDP^W4SCASK D CLEAR^W4SCASK D PUT^%W1PRM("VP","FIRE")' />
</m:if>

<m:exec expr='S EEFROM="W4FIRE" D ^%W1ARG,^W4CSS' />

<script>
<%@ include file="w1procg.jsp" %>
<%@ include file="w4digit.jsp" %>

function MsgI(Txt,Prm,Style,wd,hg,left,top,kind)
 {
  //alert("MsgI:Txt="+Txt)
  parent.MsgI(Txt,Prm,Style,wd,hg,left,top,kind)
 }


function ClickMenu(vl,cdnm)
{
  var prm="w4fire.ClickMenu;"+vl+"::"+cdnm
  //alert("prm="+prm)
  var a=<m:serverExec expr='N A S PRM=$P(PRM,";",2,20) S A=$$SBM^W4SCASK(PRM) W +$$GET^W4TMPANS("FIRE","PRINTERNUMBER")' varName='PRM' varValue='prm' />
  //parent.ifrHide("MUST")
  var prm="w4menubt.Back2Menu"
  var a=<m:serverExec expr='W $$GET^%W1PRM("HRFBACK") D KILL^%W1PRM("HRFBACK")' varName='PRM' varValue='prm' />
  a=unescape(a)
  parent.parent.tfr.location.replace(a)
  parent.parent.bot.location.replace("w4menubt.jsp?JB="+GetJB()+"&W6=<m:out expr='$$^W6ARG' />")
  parent.ifrHide("MUST")
}

function Cnc()
{
 parent.ifrHide("MUST")
}

function PageDown()
{
 var prm="w4fire.PageDown"
 //alert("PD")
 var a=<m:serverExec expr='W $$PGDN^W4MENUBT' varName='PRM' varValue='prm'/>
 //alert("a="+a)
 if (a =="END") 
  {MsgI("LASTPAGE");return }

 ShowPage()
}

function PageUp()
{
 var prm="w4fire.PgUp"
 var a=<m:serverExec expr='W $$PGUP^W4MENUBT' varName='PRM' varValue='prm'/>
 //alert("a="+a)

 if (a =="START") 
  {MsgI("FIRSTPAGE");return }

  ShowPage()
 }

function ShowPage()
{
 self.location.replace('w4fire.jsp?JB='+GetJB()+'&VZ=ASK')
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



