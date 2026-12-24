<html>
<!-- -------------------- w4zstrpr.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4ZSTRPRTCL")' />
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
function SetBorder(dt,nz,sug)
{
 if ( oldel !== null ) oldel.style.border=""
 var el=GetId(sug+dt+"_"+nz)
 if ( el !== null && el !== undefined ) 
 {
  el.style.border="solid 2px brown"
 }
 oldel=el
}

function ClickIn(dt,nz,sug)
{
 SetBorder(dt,nz,sug)

 var to="w4zstrprvw.jsp?JB="+GetJB()+"&DT="+dt+"&NZ="+nz+"&SUG="+sug+"&IN=1"
 
 CallIfr(to,"ifr",self,10,"60%","80%","20%","10%")
}

function ClickOut(dt,nz,sug)
{
 SetBorder(dt,nz,sug)

 var to="w4zstrprvw.jsp?JB="+GetJB()+"&DT="+dt+"&NZ="+nz+"&SUG="+sug+"&IN=0"
 CallIfr(to,"ifr",self,10,"60%","20%","20%","30%")
}

function Submit()
{
 self.location.replace("w4zstrpr.jsp?JB="+GetJB()+"&MEDAT="+Dat("MEDAT")+"&ADDAT="+Dat("ADDAT"))
}

function Print()
{
 GetId("divbut").style.visibility="hidden"
 self.print()

 setTimeout(function(){Back()},PRINTDELAY)
}


var ttSA
function SendAgain(dt,nz)
{
  MsgI("WAIT")
  var proc="SendAgain1('"+dt+"','"+nz+"')"
  //alert("proc="+proc)
  ttSA=setTimeout(proc,400)
}

function SendAgain1(dt,nz)
{
  var prm="w4zstrpr.SendAgain;"+dt+";"+nz
  //alert("SendAgain1.prm="+prm) 
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D ^W4ZSTR(JB,$P(PRM,";"),$P(PRM,";",2))  W 1' varName='PRM'  varValue='prm' />
  //alert("SendAgain1.a="+a)
  MsgI("DONE")
  clearTimeout(ttSA)
  self.location.reload()
}

function Back()
{
  if ( !BackHref("HRFB") )
  {
   self.location.replace("w4memshakim.jsp?JB="+GetJB())
  }
}

function OnLoad()
{
}

</script>
</head>
<body onLoad="OnLoad()" onMouseDown="ifrHide('MUST')" >
 <div align="center">
  <m:exec expr='D ^%L1WEBHD("ZSTRPROT")' />
 </div>

 <m:exec expr='D ^W4ZSTRPR' />

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
 <iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

</body>

</m:session>
</html>


















































































































































































