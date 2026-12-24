<html>
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<!-- ----------------------- w4ordvwhd.jsp ----------------- -->
<m:exec expr='S EEFROM="W4MENUHD" D ^%W1ARG,^W4CSS' /> 

<style>
body, div, p {
  user-select: text;
}
</style>

<script>

function GetId(idname,win)
 {
  if (typeof win == 'undefined' ) win=self
  return win.document.getElementById(idname)
 }

function UpdateTime()
{
  var el=GetId("curtime")
  if ( el == null || el == undefined ) return
  var prm="UpdateTime"
  el.innerHTML=<m:serverExec expr='W $ZD($H,"24:60")' varName='PRM' varValue='prm' />
  //alert("UpdateTime.a="+a)

  setTimeout(function(){UpdateTime()},60000)
}

function OnLoad()
{
 UpdateTime()
}
</script>
</head>

<body class="hdord" onLoad="OnLoad()" >
<div style="position:absolute;top:0;left:0px;cellpadding:1px;cellspacing:1px;width:100%;height:100%;border-bottom:3px groove #990000">
 <m:exec expr='D ^W4ORDVHD' />
</div>

</m:session>
</body>
</html>




