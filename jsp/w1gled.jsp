<html>
<!-- -------------------- w1gled.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<title>Global Editor 2</title>
<%@ include file="w1jbarg.jsp" %>

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W1GLED")' />
</m:if>

<m:exec expr='D ^%W1ARG,^W3CSS' /> 

<style>
body, div, p {
  user-select: text;
}
</style>

<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="w4search.jsp" %>

function Edit(Lng)
{
  var iframe = document.getElementById('ifrgl');
  var doc = iframe.contentWindow.document;

  var scrollTop = doc.documentElement.scrollTop || doc.body.scrollTop;

  sessionStorage.setItem('iframeScrollTop', scrollTop);

  if (typeof Lng == 'undefined' ) Lng=""
  var ifr=GetId("ifrgl")
  ifr.src="w1gled1.jsp?JB="+GetJB()+"&GL="+GetVl("gl")+"&DLM="+GetVl("dlm")+"&COLS="+GetVl("cols")+"&CHNLNG="+Lng
  GetId("Save").style.visibility="visible"
}

function KeyPress(e)
{ 
  if (e===null) return;
  if (e===undefined) return;
  if (e.keyCode !==13 && e.which !== 13 ) return;
  Edit()
}

function Cmd()
{
 var to="w1cmd.jsp?JB="+GetJB()+"&OPNWIN=1&FIRST=1"
 OpenWindow(to)
}

function Save()
{
 var prm="w1gled.Save"
 a=<m:serverExec expr='W $$SAVE^W1GLED' varName='PRM' varValue='prm' />
 //alert("a="+a)
 a=Trim(a)
 if ( a !=='1')
 {
   MsgA(a)
   return
 }

 GetId("ifrgl").src=""
 GetId("Save").style.visibility="hidden"
 MsgA("DONE")
}

function Back()
{
 if (BackHref("HRFB")) return
 var to="w1u.jsp?JB="+GetJB() 
 self.location.replace(to)
}

function Unload()
{
  //alert("Unload")
  var prm="w1gled.Unload"
  var a=<m:serverExec expr='K @$$^W4MAIN("VRM") W 1' varName='PRM' varValue='prm' />
}

function OnLoad()
{
}

</script>
</head>

<body onLoad="OnLoad()" onKeyPress="KeyPress(event)" >

 <m:exec expr='D ^W1GLED' />

</body>
</m:session>
</html>


















































































































































































