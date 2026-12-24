<html>
<head>
<title>Create & update "items - addons" table</title>
<!-- ---------------- W3PTSIDK --------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr="D ^%W1ARG" />
<m:if expr="$G(MSD)" >
  <m:exec expr='D PUT^%W1PRM("MSD",$G(%ARG("MSD")))' />
</m:if>

<m:exec expr='D ^W3CSS S MSD=$$GET^%W1PRM("MSD")' />
<script>

<%@ include file="w1tbl.jsp" %>
<%@ include file="w1swapline.jsp" %>
<%@ include file="w1procg.jsp" %>

function Vverx(cd)
{
 parent.SetChn()
 var scrollY=GetScrollY(self);
 setCookie("SYIS<m:out expr='$G(JB)' />",scrollY,1);
 shmv=parent.GetShmv()
 var prm=parent.GetMain()+";"+cd
 Vsv("&SWAP="+prm+";-1;"+shmv)
}

function Vniz(cd)
{
 parent.SetChn()
 var scrollY=GetScrollY(self);
 setCookie("SYIS<m:out expr='$G(JB)' />",scrollY,1);
 shmv=parent.GetShmv()
 var prm=parent.GetMain()+";"+cd
 Vsv("&SWAP="+prm+";1;"+shmv)
}

function Vsv(prm)
{
 parent.ShowPts(<m:out expr='+$G(JB)' />,prm)
}

function ChangeMaxAdd()
{
  var prm="w3ptsed.ChangeMaxAdd;"+GetVl("main")+";"+GetVl("maxadd")
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D CHNMAXADD^W3PTSIDK(PRM) W 1' varName='PRM' varValue='prm' />
  parent.SetChn()
}

function ChangeFrom()
{
  var from=GetVl("from")
  if ( from == "" )
  { 
   GetId("copyfrom").style.color="grey"
   GetId("copyfrom").disabled=true
   GetId("showfrom").style.color="grey"
   GetId("showfrom").disabled=true
  }
  else
  {
   GetId("copyfrom").style.color="black"
   GetId("copyfrom").disabled=false
   GetId("showfrom").style.color="green"
   GetId("showfrom").disabled=false
  } 
}

function ShowFrom()
{
 var from=GetVl("from")
 var to="w3showfrom.jsp?JB="+GetJB()+"&FROM="+from
 CallIfr(to,"ifr",self,10,"280","400","100","120")
}


function CopyFrom()
{
 parent.SetChn()
 var from=GetVl("from")
 Vsv("&COPYFROM="+from)
}

function SwapLineAction(newline)
{
 var oldcrd=getCookie("OLDCRD"+GetJB())
 if ( oldcrd==null || oldcrd == 'undefined' ) return

 prm="w3ptsidk.Action;"+newline+";"+oldcrd
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SWAPN^W3PTSIDK(PRM)' varName='PRM' varValue='prm' />
 //alert("a="+a)

 a=Trim(a)
 if ( a !=='1')
 {
   MsgA("ERROR")
   return false
 }

  parent.SetChn()
  Vsv()

  return true
} 

function OnChangePrc(el,main,np,cd)
{
 parent.SetChn()
 var prm="w3ptsidk.OnChangePrc;"+el.value+";"+main+";"+np+";"+cd
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$CHNPRC^W3PTSIDK(PRM)' varName='PRM' varValue='prm' />
}

function OnChangeQn(el,main,np,cd)
{
 parent.SetChn()
 var prm="w3ptsidk.OnChangeQn;"+el.value+";"+main+";"+np+";"+cd
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$CHNQN^W3PTSIDK(PRM)' varName='PRM' varValue='prm' />
}

function OnLoad()
{
  var scrY=getCookie("SYIS"+GetJB());
  setCookie("SYIS"+GetJB(),0,1);
  if (scrY==null) scrY=0;
  if (scrY==undefined) scrY=0;
  if (scrY=="") scrY=0;
  scrollTo(1,scrY)

  var t=GetId("divtbfx")
  var scrT=getCookie("scrT"+GetJB());
  //console.log("scrT="+scrT)
  if (scrT==null) scrT=0
  if (t) t.scrollTop=scrT

  var wasLoad=getCookie("WASLOAD")
  //alert("WASLOAD="+wasLoad)
  if ( wasLoad !==null && wasLoad !== undefined )
  {
   if ( wasLoad == '1' ) return
  }
  setCookie("WASLOAD",'1',1)
  //alert("OnLoad.MainChange") 
  parent.MainChange(GetJB())
}

</script>
</head>

<body onLoad="OnLoad()">
<m:exec expr='D ^W3PTSIDK' />

<iframe id="ifr" class="ifr"></iframe>
<div id="divbrd"
 style="position:absolute;border:solid 2px brown;visibility:hidden"
 onmouseup="MouseUp(event,'TblPts')"
 onmousemove="MouseMove(event,'TblPts')"
>
</m:session>
</body>
</html>




