
<html>
<!-- -------------------- w4tab.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS,^W4CSS' />

<style>
 .tab {
        border-right:2px grey solid;
        border-left:2px grey solid;
        border-top:2px grey solid;
        text-align:center
      } 
</style>


<script>
<%@ include file="w1prcg.jsp" %>

var oldel=null

function OnTabClick(tabto,n)
{
  //alert("w4tab.OnTabClick")
  if ( oldel !== null )
  {
   oldel.style.backgroundColor="lightgrey"
   oldel.style.fontWeight="normal"
   oldel.style.fontSize='<m:out expr='$$^W3FSZ(11)' />'
  } 
  var el=GetId("tab"+n)
  if ( el== null || el == undefined ) return

  el.style.backgroundColor="white"
  el.style.fontWeight="bold"
  el.style.fontSize='<m:out expr='$$^W3FSZ(12)' />'

  var chn=getCookie("CHNTAB"+GetJB())
  //alert("chn="+chn)
  if ( chn == '1' )
  { 
    //alert("Was Changed")
    AskSave()
  }
  setCookie("CHNTAB"+GetJB(),"",0)
  oldel=el

  if ( tabto !== "" )
  {
   var to=tabto+"?JB="+GetJB()+"&TAB="+n+"&FIRST=1"
   //alert("OnTabClick.to="+to)
   GetId("ifr").src=to
  }
}

function AskSave()
{
 var yes=confirm(Txt4Msg("SAVECHANGES"))
 //alert("yes="+yes) 
 var ifr=GetId("ifr").contentWindow
 if (yes) { ifr.Submit() }
}

function OnLoad()
{
  oldel=GetId("tab1")
  var prm="w4tab.OnLoad;<m:out expr='$G(%ARG("MENU"))' />;<m:out expr='$G(%ARG("TAB"),1)' />;1"
  var tabto=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$TABTO^W4TAB(PRM)' varName='PRM' varValue='prm' />
  tabto=Trim(tabto)
  //alert("OnLoad.tabto="+tabto)
  if ( tabto == '<PUSTO>') return 
  OnTabClick(tabto,1)
}

function Back()
{
  var chn=getCookie("CHNTAB"+GetJB())
  if ( chn == '1' )
  { 
    AskSave()
  }
  setCookie("CHNTAB"+GetJB(),"",0)
  oldel=null

  BackHref("HRFB")
}
</script>

</head>

<body onLoad="OnLoad()">
<div align="center" dir="<m:out expr='$$^%W1DIR' />" >
<m:exec expr='D ^W4TAB' />
 <iframe name="cwindow" id="ifr" class="ifr" name="frtab"
  style="visibility:visible;background-color:white;top:<m:out expr='$$^W4KF(80)' />px;height:88%;width:90%;left:5%"
 >
 </iframe>
</div> 

</body>
</m:session>
</html>


















































































































































































