<html>
<!-- ------------------- w4msg.jsp --------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S %ARG("TXT")=$G(%ARG("TXT")) I %ARG("TXT")="",$L($G(%ARG("MSG"))) S %ARG("TXT")=%ARG("MSG")' />
<style>
 <m:out expr='$$FONTFM^W4CSS1' />
</style>
<head>
<title>Message</title>

<style>
button { 
 display:flex;
 justify-content:center;
 align-items:center
}
</style>

<script>

function OK()
{
 var prm=""
 parent.MsgOK()
 Close()
} 

function Cancel()
{
 var prm=""
 if ( typeof parent.MsgCancel == 'function' )
 {
  parent.MsgCancel()
 }
 Close()
}

function Close()
{
 <m:if expr='$L($G(%ARG("CLOSE")))' >
  eval('<m:out expr='%ARG("CLOSE")' />')
 </m:if>

 if ( typeof parent.MsgClose == 'function' )
 {
  parent.MsgClose()
 }
}

function OnLoad()
{
 var a=<m:serverExec expr='D PUT^%W1PRM("OKMSG",0) W 0' />
}

</script>
</head>
<m:exec expr='I $G(%ARG("STYLE"))="" S %ARG("STYLE")="font-size:"_$$^W3FSZ(18)_";background-color:yellow"' /> 

<body bgcolor="white" style="<m:out expr='$TR($G(%ARG("STYLE")),"#","")' />" onBlur='self.focus()' >

<br />

<div align="center" dir="<m:out expr='$$^%W1DIR' />" >
 <m:out expr='$$^W4MSG(%ARG("TXT"),$G(%ARG("PRM")))' />
</div> 

<m:if expr='$G(%ARG("KIND"))<2!($G(%ARG("KIND"))="")'>
 <div align="center" >
  <br />
  <button style="width:<m:out expr='$$^W4KF(120)' />px;height:<m:out expr='$$^W4KF(50)' />px;font-size:<m:out expr='$$^W3FSZ(18)' />" onClick="Close()" />
    <m:out expr='$S(+$G(%ARG("KIND"))=1.5:"Cancel",1:"Close")' />
  </button> 
 </div>
</m:if>

<m:if expr='$G(%ARG("KIND"))=2'>
 <div align="center" >
  <br />
  <button style="width:<m:out expr='$$^W4KF(120)' />px;height:<m;out expr='$$^W4KF(60)' />px;font-size:<m:out expr='$$^W3FSZ(18)' />" onClick="OK()" />OK</button>&nbsp;
  <button style="width:<m:out expr='$$^W4KF(120)' />px;height:<m:out expr='$$^W4KF(60)' />px;font-size:<m:out expr='$$^W3FSZ(18)' />" onClick="Cancel()" />Cancel</button>
 </div>
</m:if>

</m:session>
</body>
</html>



























