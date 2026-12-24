<html>
<!-- ------------------- w3msg.jsp --------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<link rel="stylesheet" href="w3.css">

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
 //alert('1')
 var prm=""
 if ( typeof parent.MsgOK == 'function' )
 {
  parent.MsgOK()
 }
 Close()
} 

function OnKeyPress(ev)
{
 if ( ev.keyCode == 13 ) OK()
 if ( ev.which == 13 ) OK()
}

function Cancel()
{
 var prm=""
 if ( typeof parent.MsgCancel == 'function' )
 {
  parent.MsgCancel()
 }

  parent.ifrHide('MUST','ifrmsg')
}

function Close()
{
 //alert("w3msg.Close")
 <m:if expr='+$G(%ARG("KIND"))=1.5'>
  Cancel()
  return 
 </m:if>

 <m:if expr='$L($G(%ARG("CLOSE")))' >
  <m:out expr='%ARG("CLOSE")' />
  return
 </m:if>

 var ID="<m:out expr='$G(%ARG("ID"))' />"

 if ( typeof parent.MsgClose == 'function' )
 {
  //alert("w3msg.MSGCLOSE.parenthrf="+parent.location.href)
  parent.ifrHide("MUST",ID)
  parent.MsgClose()
  return
 }

 //alert("ID="+ID)
 parent.ifrHide("MUST",ID)

 SetFocus2Id()
}

function FocusTo()
{
 var focusto=getCookie("MSGFOCUS"+GetJB())
 setCookie("MSGFOCUS"+GetJB(),"",0)

 if ( focusto !== null && focusto !== undefined )
 {
   var el=GetId(focusto,parent)
   if ( el !== null && el !== undefined )
   {
     el.focus()
     el.select()
   }
 } 
}

function OnLoad()
{
 var a=<m:serverExec expr='D PUT^%W1PRM("OKMSG",0) W 0' />
 document.getElementById("ok").focus() 

<m:if expr='$G(%ARG("KIND"))=1&(+$G(@$$^W4PRM@("NOCLSMSG"))=0)'>
 setTimeout("Close()",3000)
</m:if>
}

</script>
</head>

<m:exec expr='I $G(%ARG("STYLE"))="" S %ARG("STYLE")="font-size:"_$$^W3FSZ(18)_";background-color:yellow"' /> 

<body style="<m:out expr='$TR($G(%ARG("STYLE")),"#","")' />" onLoad='OnLoad()' >

<m:exec expr='D PUT^%W3DEB("W3MSG","ARG=[%ARG")' />

<m:if expr='$L($$^W3MSG($G(%ARG("MSG"))),";")+$L($G(%ARG("PRM")))<30' >
 <p></p>
</m:if>

<div align="center" dir="<m:out expr='$$^%W1DIR' />" 
> 
<m:if expr='$$^W4TABLET=2'>
 <br> 
</m:if>

<m:if expr='$D(%ARG("MSG"))&$D(%ARG("PRM"))' >
 <div align="center" dir="<m:out expr='$$^%W1DIR' />" 
 > 
  <m:if expr='$E(%ARG("MSG"),1,3)="<!>"' >
     <m:out expr='$$H2U^%L1FRM($E(%ARG("MSG"),4,255))' />
  </m:if>

  <m:if expr='($E(%ARG("MSG"),1,3)="<!>")=0' >
    <m:exec expr='W $$^W3MSG(%ARG("MSG")_"~"_%ARG("PRM"))' />
  </m:if>
 </div> 
</m:if>

<m:if expr='$G(%ARG("KIND"))<2!($G(%ARG("KIND"))=4)'>
 <div align="center"
 >
  <br />
  <button id="ok" style="width:<m:out expr='$S(+$$SMALL^W4SMALL!($$^W4TABLET=2):200,1:70)' />px;height:<m:out expr='$S(+$$SMALL^W4SMALL!($$^W4TABLET=2):160,1:$$^W4KF(50))' />px;font-size:<m:out expr='$$^W3FSZ(12)'/>" onClick="Close()" onKeyPress="Close()" />
   <m:out expr='$S(+$G(%ARG("KIND"))=1.5:"Cancel",1:"Close")' />
  </button>
 </div>
</m:if>

<m:if expr='$G(%ARG("KIND"))=2'>
 <div align="center" 
 > 
  <br />
  <button id="ok" style="width:<m:out expr='$S(+$$SMALL^W4SMALL!($$^W4TABLET=2):200,1:70)' />px;height:<m:out expr='$S(+$$SMALL^W4SMALL!($$^W4TABLET=2):160,1:50)' />px;font-size:<m:out expr='$$^W3FSZ(12)' />" onClick="OK()" onKeyPress="OnKeyPress(event)" />OK</button>&nbsp;
  <button id="cnc" style="width:<m:out expr='$S(+$$SMALL^W4SMALL!($$^W4TABLET=2):200,1:70)' />px;height:<m:out expr='$S(+$$SMALL^W4SMALL!($$^W4TABLET=2):160,1:50)' />px;font-size:<m:out expr='$$^W3FSZ(12)' />" onClick="Cancel()" />Cancel</button>
 </div>
</m:if>

</div>

</m:session>
</body>
</html>



























