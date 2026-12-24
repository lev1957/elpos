<html>
<head>
<!-- ---------------- W3HRIDK --------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr="D ^%W1ARG,^W3CSS" />

<script>

<%@ include file="w1tbl.jsp" %>
<%@ include file="w1procg.jsp" %>
<%@ include file="w1swapline.jsp" %>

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
 parent.ShowPhr(GetJB(),prm)
}

function SwapLineAction(newline)
{
 var oldcrd=getCookie("OLDCRD"+GetJB())
 if ( oldcrd==null || oldcrd == 'undefined' ) return

 prm="w3phridk.Action;"+newline+";"+oldcrd
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SWAPN^W3PHRIDK(PRM)' varName='PRM' varValue='prm' />

 a=Trim(a)
 if ( a !=='1')
 {
   //alert("a="+a)
   MsgA("ERROR")
   return false
 }
  parent.SetChn()

  Vsv()

  return true
} 

function OnLoad()
{
  var scrY=getCookie("SYIS"+GetJB());
  setCookie("SYIS"+GetJB(),0,1);
  if (scrY==null) scrY=0;
  if (scrY==undefined) scrY=0;
  if (scrY=="") scrY=0;
  scrollTo(1,scrY)
}
</script>
</head>

<body onLoad="OnLoad()">
<m:exec expr='D ^W3PHRIDK' />

<div id="divbrd"
 style="position:absolute;border:solid 2px brown;visibility:hidden"
 onmouseup="MouseUp(event,'TblPhr')"
 onmousemove="MouseMove(event,'TblPhr')"
>
</m:session>
</body>
</html>




