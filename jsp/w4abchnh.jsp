<html>
<!-- ----------- w4abchnh.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<m:exec expr='S EEFROM="W4ABCHNH" D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W3ORD")' />
</m:if>
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W4ABCHNH" D ^W4CSS' />

<script>
<%@ include file="w1procg.jsp" %>
<%@ include file="w4proc.jsp" %>
<%@ include file="w4digit.jsp" %>

function OnKeyPress(ev)
{
 var cd=ev.keyCode
 if (!cd) cd=ev.which
 if ( EnterPressed(cd) ) { Sbm() ; return }
}

function ClickLetter(dg)
{
 var rkv=GetId("rkvid")
 //alert(rkv.style.backgroundColor)
 var bgc=rkv.style.backgroundColor
 if (bgc.indexOf('blue')>-1 || bgc == '#00008b')
  { rkv.value=""
    rkv.style.backgroundColor='white';
    rkv.style.color='black';
  }
 rkv.value=rkv.value+String.fromCharCode(dg)
}

function DelLetter(dg)
{
 var rkv=GetId("rkvid")
 var vl=rkv.value
 var len=vl.length
 if (len<1) return;
 var bgc=rkv.style.backgroundColor
 if (bgc.indexOf('blue')>-1 || bgc== '#00008b' )
  { 
    rkv.style.backgroundColor='white';
    rkv.style.color='black';
  }
 rkv.value=vl.substr(0,len-1)
}


function HiddenMe()
{
  parent.bot.Exit()
}

function EraseTxt()
{
  GetId("rkvid").value=""
} 


function Sbm(Prm)
{
  var txt="<m:out expr='$$CLWEBKV^%L1FRM($G(%ARG("TXT")))' />"
  var rkv=GetId("rkvid")
  var rkvl=rkv.value
  if (Prm=="NO") rkvl=""

  var prm=rkvl
  if ( rkvl == "" && Prm !== "NO" )
   {
    MsgIfr(self,"ifrmsg","MUSTBETEXT")
    return 
   }
  var jb=GetJB()
  //alert("w4abc: Sbm : prm="+prm)
  prm="w4abchnh.Sbm;"+prm
  var a=<m:serverExec expr='S PRM=$P(PRM,";",2,20) W $$SBM^W4ABCHNH(PRM)' varName='PRM' varValue='prm' />
  //alert("w4abc: Sbm : a="+a)
  Rest()
}

function Rest()
{
 var a=parent.location.href
 //alert("a="+a)
 if ( a.indexOf("&DISCNIS=1") > -1 )
 {
   var to="w4ordvw.jsp?JB="+GetJB()+"&ORD=<m:out expr='$$GETP^%W1PRM("HZM")' />&FIRST=1"
   parent.location.replace(to)
   return
 }

 self.location.replace("w4payvw.jsp?JB="+GetJB())
 parent.fn.location.replace("w4payfn.jsp?JB="+GetJB())
}

function Back()
{
 self.location.replace("w4payvw.jsp?JB="+GetJB()+"&VT=6&VZ=CMNT&START=1")
 parent.fn.location.replace("w4paykb.jsp?JB="+GetJB()+"&VT=6&VZ=CMNT")
}

function Cnc()
{
  Back()
}

function OnUnload()
{
 var prm="w4abchnh.OnUnload"
 var a=<m:serverExec expr='D KILL^%W1PRM("W4ABC") D KILL^%W1PRM("TOOLD") W 1' varName='PRM' varValue='prm' /> 
} 

function OnLoad()
{
 var prm="w4abchnh.OnLoad"
 var a=<m:serverExec expr='D PUT^%W1PRM("W4ABC",1) W 1' varName='PRM' varValue='prm' />
 GetId("rkvid").focus()
}

</script>

</head>
<body onUnload='OnUnload()' onLoad='OnLoad()' >
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
<m:exec expr='D ^W4ABCHNH' />

</m:session>
</body>
</html>


