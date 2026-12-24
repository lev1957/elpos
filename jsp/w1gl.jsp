<html>
<!-- -------------------- w1gl.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W1GLED")' />
</m:if>

<m:exec expr='D ^%W1ARG,^W3CSS' /> 

<script>

<%@ include file="w1procg.jsp" %>

function Edit()
{
 var ifr=GetId("ifrgl")
 ifr.src="w1gled1.jsp?JB="+GetJB()+"&GL="+GetVl("gl")+"&DLM="+GetVl("dlm")+"&COLS="+GetVl("cols")
 GetId("Save").style.visibility="visible"
}

function KeyPress(e)
{ 
  if (e===null) return;
  if (e===undefined) return;
  if (e.keyCode !==13 && e.which !== 13 ) return;
  Edit()
}

function Save()
{
 var prm="w1gl.Save"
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
}

function Unload()
{
  //alert("Unload")
  var prm="w1gl.Unload"
  var a=<m:serverExec expr='K @$$^W4MAIN("VRM") W 1' varName='PRM' varValue='prm' />
}

</script>
</head>

<body onUnload="Unload()" onKeyPress="KeyPress(event)" >

 <m:exec expr='D ^W1GLED' />

</body>
</m:session>
</html>


















































































































































































