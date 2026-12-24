<html>
<!-- ----------- w4sgyom.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S EEFROM="W4XMENU" N W3CSS S W3CSS("NOBODY")="" D ^%W1ARG,^W4CSS' />

<script>
<%@ include file="w1proc.jsp" %>
<%@ include file="w4digit.jsp" %>

function MsgI(Txt,Prm,Style,wd,hg,left,top,kind)
 {
  //alert("MsgI:Txt="+Txt)
  parent.MsgI(Txt,Prm,Style,wd,hg,left,top,kind)
 }

function ShowOrder(ord)
{
 var to="w4ordvw.jsp?JB="+GetJB()+"&ORD="+ord+"&OPNWND=1&FIRST=1"
 OpenWindow(to)
}

function Back()
{

  var net=localStorage.getItem("NET2"+GetJB())
  //alert("w4xmenu.net="+net)

  if ( net == "1")
  {
   //var message = "SGYOMIFRCLOSE~ifrmenu"
   var message = "CloseTelMenu"
   var targetWindow = window.parent
   targetWindow.postMessage(message, '*')
   localStorage.removeItem("NET2"+GetJB())
   return
  }

 //alert("Back.Small="+Small()) 
 if ( Small() ) { BackHref("HRFX") ; return } // -- 11.10.23
 <m:if expr='$$GETP^%W1PRM("VP")["XMENU"'>
  if ( BackHref("HRFX") ) return
 </m:if>

 parent.ifrHide("MUST","ifrmenu") 
}

function OnLoad()
{
} 

function OnUnload()
{ 
} 
</script>

</head>
<body style="background-color:white" onLoad='OnLoad()' onUnload="OnUnload()" >

<m:exec expr='S A=$$^W4SGYOM($$REPORT^W4SGYOM,$$DISP^W4SGYOM)' />

<script>
 <m:if expr='+$$DISP^W4SGYOM=0' >
   parent.ifrHide("MUST","ifrmenu")
 </m:if>
</script>
</m:session>
</body>
</html>



