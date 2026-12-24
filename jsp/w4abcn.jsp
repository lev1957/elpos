<html>
<!-- ----------- w4abcn.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<m:exec expr='S EEFROM="W4ABCN" D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W3ABCN")' />
</m:if>
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^W4CSS D:$G(%ARG("FIRST")) INIT^W4ABCN' />

<script>
<%@ include file="w1proc.jsp" %>
<%@ include file="w4proc.jsp" %>
<%@ include file="w4digit.jsp" %>

var winparent=parent

function OnKeyPress(ev)
{
 var cd=ev.keyCode
 if (!cd) cd=ev.which
 if ( EnterPressed(cd) ) { Sbm() ; return }
}

function HiddenMe()
{
}

function Sbm(Prm)
{
  ClearABC()

  if ( typeof Prm == 'undefined' ) Prm=""
  var txt="<m:out expr='$$CLWEBKV^%L1FRM($G(%ARG("TXT")))' />"

  //alert("w4abc: Sbm : prm="+prm)
  var a=<m:serverExec expr='S PRM=$P(PRM,";",2,20) W $$SBM^W4ABCN(PRM) D KILL^%W1PRM("W4ABCN")' varName='PRM' varValue='prm' />
  a=Trim(a)
  //alert("w4abcn: Sbm : a="+a)
}

function Close()
{
  BackEl()
  ClearABC()
  parent.ifrHide('MUST','ifr')
  RestFrameSet()
/*
  if ( winparent !== null && winparent !== undefined )
  {
   if ( GetId("virtkbtn",winparent))
   {
    GetId("virtkbtn",winparent).click()
   }
  } 
*/
}

function ClearABC()
{ 
  var prm="w4abcn.Restore"
  var a=<m:serverExec expr='D KILL^W4ABCN W 1' varName='PRM' varValue='prm' />
}

function ParentId()
{
 var pid="<m:out expr='$G(%ARG("PARENTID"))' />"
 var arr=pid.split(".")
 var part2=arr.pop()
 var part1=arr.join(".")
 var st="window.top."+part1
 //alert("st="+st)
 if ( part1 !== "" ) winparent=eval(st)
 pid=part2
 //alert("winparent="+winparent.location.href)
 return pid
}

function BackEl()
{
 var parentel=GetId(ParentId(),winparent)
 if ( parentel !== "" && parentel !== null && parentel !== undefined )
 { parentel.style.backgroundColor = "white"
   setCookie("ABCSEL"+GetJB(),"",0)
 }
}

function ABCNUp(K,SCRN)
{
 BackEl()
 winparent.GetPrevNextKB(K,SCRN,"UP")
}

function ABCNDown(K,SCRN)
{
 if ( typeof SCRN == "undefined" ) SCRN=""
 BackEl()
 //alert("w4abcn.ABCDown.K="+K) 
 winparent.GetPrevNextKB(K,SCRN,"DOWN")
}

function OnLoad()
{
 var prm='w4abcn.OnLoad'
 var a=<m:serverExec expr='D PUT^%W1PRM("W4ABCN",1) W 1' varName='PRM' varValue='prm' />

 var parentid=ParentId()
 //alert("w4abcn.parentid="+parentid)
 
 var el=GetId(parentid,winparent)
 if ( el == undefined || el == null ) return
 //el.focus()
}

function OnUnload()
{
 var prm='w4abcn.OnUnload'
}

</script>

</head>
<body onUnload='OnUnload()' onLoad='OnLoad()' >
<m:exec expr='D ^W4ABCN($G(%ARG("TXT")))' />

</m:session>
</body>
</html>






