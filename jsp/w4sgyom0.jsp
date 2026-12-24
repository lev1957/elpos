<html>
<!-- ----------- w4sgyom.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S EEFROM="W4XMENU" N W3CSS S W3CSS("NOBODY")="" D ^%W1ARG,^W4CSS' />

<script>
<%@ include file="w1procg.jsp" %>
<%@ include file="w4digit.jsp" %>

function MsgI(Txt,Prm,Style,wd,hg,left,top,kind)
 {
  //alert("MsgI:Txt="+Txt)
  parent.MsgI(Txt,Prm,Style,wd,hg,left,top,kind)
 }

function Back()
{
 if ( Small() ) { BackHref("HRFX") ; return }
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
 <m:if expr='+$$DISP^W4SGYOM' >
   var divxyz=parent.document.getElementById("XYZ")
   var divx=parent.document.getElementById("X")
   divxyz.style.visibility="hidden"
   divx.style.zIndex=10
   divx.style.visibility="visible"
   parent.document.getElementById("ifrtbl").style.visibility="hidden"
   parent.document.getElementById("PgUp").style.visibility="hidden"
   parent.document.getElementById("PgDn").style.visibility="hidden"

 </m:if>
 <m:if expr='+$$DISP^W4SGYOM=0' >
   parent.ifrHide("MUST","ifrmenu")
 </m:if>
</script>
</m:session>
</body>
</html>



