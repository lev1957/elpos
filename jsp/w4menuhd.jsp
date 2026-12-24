
<html>
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<!-- ----------------------- w4menuhd.jsp ----------------- -->
<m:exec expr='S EEFROM="W4MENUHD" D ^%W1ARG,^W4CSS' /> 

<m:if expr='$D(^[$$^W3MAIN]TMPORD(JB,1))=0&(+$$SOAD^W3HZMST(JB)=0)&(+$$MTAW^W4WAITER)' >
 <m:exec expr='D PUT^W3HZMST(JB,"SOAD",1)' />
</m:if>

<m:if expr='$$^W4DLVCSR=2' >
<style>
 td { color:<m:out expr='$$HDORDFG^W4BGBODY' /> }

body, div, p {
  user-select: text;
}
</style>

</m:if>

<script>

<%@ include file="w1prcg.jsp" %>
<%@ include file="w4proc.jsp" %>
<%@ include file="w4procord.jsp" %>

function Ur()
{
  var prm="w4proc.Ur"
  var a=<m:serverExec expr='N A S A=$$UR^W4MENU S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
  a=Trim(a)
  if (a == '<PUSTO>' ) a = ' '
  return a
}

function ShowHd(FullHd)
{
 if ( parseInt(Ur()) >2 ) 
 { 
  parent.tfr.MsgI("MUSTTERMINATEINPUT")
  return
 } 

 var prm="w4menuhd.ShowFullHd;"+FullHd
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("FULLHD",PRM) W 1' varName='PRM' varValue='prm' />
 self.location.reload()

 if ( parseInt(Ur()) == 1 ) 
 {
  parent.tfr.location.reload()
 }
}

function KeyPress(jb,e)
 {
  if (e===null) return;
  if (e===undefined) return;
  if (e.keyCode !==13 && e.which !== 13 ) return; 
  ClickSrch();
 }

function ClickSrch()
{
 var VL;
 VL=document.getElementById("srcid");
 if (VL===null ) return;
 if (VL===undefined ) return;
 var vl=VL.value
 if ( vl == '0' )
 {
   Psw("ZERO")
   return
 } 

 Search(vl);
}

function Search(VL)
{
  VL=U2L(VL)
  //alert("VL="+VL)
  var to="w3hzprtn.jsp?JB=<m:out expr='$G(JB)' />&NMB=00000&MENU=1&CDKV=&SRCH="+VL

  parent.mnp.prt.location.replace(to) 
}

function Psw(lvl)
{
 hrf=parent.mnp.prt.location.href 
 PutHrf("HRFP3",hrf)
 var to="w4chkpsw.jsp?JB="+GetJB()+"&LVL="+lvl
 parent.mnp.prt.location.replace(to) 
}

function ToGroups()
{
 var to="w4hztfr.jsp?JB="+GetJB()+"&FIRST=1"
 parent.tfr.location.replace(to)
}

function ToItems(cdkv)
{
 if ( parseInt(Ur()) >2 || NoEd() ) 
 { 
  POrd().MsgI("MUSTTERMINATEINPUT") // was tfr
  return
 } 

 var prm="w4menuhd.TfrClick"
 var a=<m:serverExec expr='D:$$GRITVW^W4PRM PUT^%W1PRM("FULLFAST",1) D KILL^%W1PRM("SUBGR") D UR2^W4HZPRTN W 1' varName='PRM' varValue='prm' />
 var to="w4hzprtn.jsp?JB="+GetJB()+"&CDKV="+cdkv+"&FIRST=1"
 //alert("to="+to)
 parent.tfr.location.replace(to)
 BotReload()
}

function OnLoad()
{
  //alert("w4menuhd-OnLoad")
  setCookie("NEWLINES"+GetJB(),"",0)
  setCookie("PROCEND"+GetJB(),"",0)
  setCookie("SALEAUTO"+GetJB(),"",0)
}

</script>
</head>

<body class="hdord" onLoad="OnLoad()" 
>
<div style="position:absolute;top:0;left:0;padding:0px;width:100%;height:100%;" >
 <m:exec expr='D ^W4MENUHD' />
</div>

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

</m:session>
</body>
</html>







