<html>
<!-- ----------- w4bonbt.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<%@ include file="w4boncss.jsp" %>

<style>
td { font-weight:bold } 
</style>

<script>
<%@ include file="w1procg.jsp" %>

function CloseMenu()
{
  parent.hd.CloseMenu()
}

function MoveOrds(sh)
{
 var prm="w4bonvw.MoveOrds;"+sh
 //alert("MoveOrds.prm="+prm)
 var a=<m:serverExec expr='D KILL^%W1PRM("NEWORDBLINK") S PRM=$$^W4PRMSRV(PRM) W $$MVORDS^W4BONNEW(PRM)' varName='PRM' varValue='prm' />
 parent.vw.location.reload()
 parent.hd.PbtReload()
}

var prblink=0
var tblink
var DLYBLINK=800

function Blink1()
{
  var el=GetId("frw")
  //alert("Blink1.el="+el)
  if ( el == null || el == undefined ) return
  el.innerHTML=""
  tblink=setTimeout("Blink0()",DLYBLINK)
}

function Blink0()
{
  var el=GetId("frw")
  if ( el == null || el == undefined ) return
  var prm="w4bonbt.Blink0"
  var a=<m:serverExec expr='W $$ARROWFWD^W4BONBT' varName='PRM' varValue='prm' />
  //alert("Blink0.a="+a)
  el.innerHTML=a
  a=<m:serverExec expr='W +$$GETP^%W1PRM("NEWORDBLINK")' varName='PRM' varValue='prm' />
  if ( a == '0' )
  {
    if ( tblink !== null && tblink !== undefined ) clearTimeout(tblink)
    return
  }

  tblink=setTimeout("Blink1()",DLYBLINK)
}

function OnLoad()
{
 var prm="w4bonvw.OnLoad"
 var a=<m:serverExec expr='W +$$GETP^%W1PRM("NEWORDBLINK")' varName='PRM' varValue='prm' />
 //alert("a="+a)
 if ( a == '1' ) // -- new orders on next screen
 {
   tblink=setTimeout("Blink1()",DLYBLINK)
 }

}
</script>

</head>

<body style="background-color:white" onLoad="OnLoad()" >

<m:if expr='+$G(%ARG("MENU"))'>
 <div id="divhd" align="center" dir="<m:out expr='$$^%W1DIR' />" class="btnclose" style="top:10px" >
  <button style="width:100%;font-size:<m:out expr='$$^W3FSZ(16)' />;color:red" <m:out expr='$$^W4TOUCH' />="CloseMenu()" ><m:out expr='$$^%W1DICT("CLOSE")' /></button>
 </div>
</m:if>

<m:if expr='+$G(%ARG("MENU"))=0'>
 <m:exec expr='D ^W4BONBT' />
</m:if>
</m:session>
</body>
</html>






