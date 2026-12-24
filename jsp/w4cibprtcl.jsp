
<html>
<!-- -------------------- w4cibgprtcl.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4CIBPRTCL")' />
</m:if>
<m:exec expr='D ^W3CSS' />

<head>
<script>
<%@ include file="w1proc.jsp" %>
<%@ include file="w4procl.jsp" %>

var oldel=null 

function OldBorderClear()
{
  if ( oldel !== null && oldel !== undefined ) oldel.style.border=""
}

var oldtr=null 

function CurrentTr(Id)
{
  if ( oldtr !== null )  oldtr.style.backgroundColor=""
  GetId("tr"+Id).style.backgroundColor="lightgrey"
  oldtr=GetId("tr"+Id)
}

var oldel = null 
function SetBorder(dt,sug)
{
 if ( oldel !== null ) oldel.style.border=""
 var el=GetId(sug+dt)
 if ( el !== null && el !== undefined ) 
 {
  el.style.border="solid 2px brown"
 }
 oldel=el
}

function ClickIn(dt)
{
 SetBorder(dt)

 var to="w4cibprvw.jsp?JB="+GetJB()+"&DT="+dt+"&IN=1"
 
 CallIfr(to,"ifr",self,10,"60%","80%","20%","10%")
}

function ClickOut(dt)
{
 SetBorder(dt)

 var to="w4cibprvw.jsp?JB="+GetJB()+"&DT="+dt+"&IN=0"
 CallIfr(to,"ifr",self,10,"60%","20%","20%","30%")
}

function Submit()
{
 self.location.replace("w4cibprtcl.jsp?JB="+GetJB()+"&MEDAT="+Dat("MEDAT")+"&ADDAT="+Dat("ADDAT"))
}

function Print()
{
 GetId("divbut").style.visibility="hidden"
 self.print()

 setTimeout(function(){Back()},PRINTDELAY)
}


var ttSA
function SendAgain(dt)
{
  MsgI("WAIT")
  ttSA=setTimeout('SendAgain1("'+dt+'")',400)
}

function SendAgain1(dt)
{
  var prm="w4cibprtcl.SendAgain;"+dt
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D ^W4CIBPRT(PRM) W 1' varName='PRM'  varValue='prm' />
  MsgI("DONE")
  clearTimeout(ttSA)
  self.location.reload()
}

function Back()
{
  if ( !BackHref("HRFB") )
  {
   self.location.replace("w4mitems.jsp?JB="+GetJB())
  }
}

function OnLoad()
{
}

</script>
</head>
<body onLoad="OnLoad()" onMouseDown="ifrHide('MUST')" >
 <div align="center">
  <m:exec expr='D ^%W1HD("SND2CIBPROTOCOL")' />
 </div>

 <m:exec expr='D ^W4CIBPR' />

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
 <iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

</body>
</m:session>
</html>


















































































































































































