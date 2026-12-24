<html>
<!-- ----------- w4csrrep1.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='N W3CSS S W3CSS("NOBODY")="" D ^%W1ARG,^W4CSS' />

<script>
<%@ include file="w1proc.jsp" %>
<%@ include file="w4digit.jsp" %>

function Back()
{
 parent.ifrHide('MUST','ifr')
}

function ClickMam(lmam)
{
  var hrf=self.location.href
  hrf=HrefWithoutPrmS(hrf,"&LMAM")
  hrf=hrf+"&LMAM="+lmam
  self.location.replace(hrf)
}

function ClickDop()
{
 var hrf=self.location.href
 hrf=HrefWithoutPrmS(hrf,"&DOP")
 hrf=hrf+"&DOP="+GetVl("dop")
 //alert("hrf="+hrf)
 self.location.replace(hrf)
 Mrq("visible")
}
 
function ClickForm()
{
 var rep
 var repform=document.getElementsByName("repform")
 if ( repform[1].checked ) rep=1
 else { rep=0 }
 var hrf=self.location.href
 hrf=HrefWithoutPrmS(hrf,"&REPFORM")
 hrf=hrf+"&REPFORM="+rep
 self.location.replace(hrf)
}

function Mrq(vl)
{
 var mrq=GetId("mrq",parent) 
 if ( mrq !== null && mrq !== undefined ) mrq.style.visibility=vl
}

function OnLoad()
{
 var dop=GetId("dop")

 if ( dop == null || dop == undefined )
 {
  var prn=GetId("tdprint",parent)
  //alert("prn="+prn)
  if ( prn !== null && prn !== undefined ) 
  { 
   prn.style.display="block"
  }

  Mrq("hidden")
  return
 }
 
 Mrq("hidden")

 dop.focus()
} 

function ShowOrder(ord)
{
 var to="w4ordvw.jsp?JB="+GetJB()+"&ORD="+ord+"&OPNWND=1&FIRST=1"
 OpenWindow(to)
}

function OnUnload()
{ 
} 
</script>

</head>
<body style="background-color:white" onLoad='OnLoad()' onUnload="OnUnload()" >
<m:exec expr='S A=$$^W4TELREP($G(%ARG("CODREP")))' />

<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
<iframe name="cwindow" id="ifr" class="ifr"></iframe>

</m:session>
</body>
</html>



