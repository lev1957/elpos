<html>
<!-- -------------------- w4mrkmanrep.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS' />

<script>

<%@ include file="w1proc.jsp" %>

var cnt=0
var cnt1=0 
var sec=0 
var t

function ShowProt()
{
 var prm="w4mrkmanrep.ShowProt"
 a=<m:serverExec expr='W $$GETPROT^W4MRKMAN' varName='PRM' varValue='prm' />
 a=Trim(a)
 //alert("ShowProt.a="+a)
 GetId("divprot").innerHTML=a

 var prm="w4mrkmanrep.ShowProt"
 var a=<m:serverExec expr='W +$$GETP^%W1PRM("MRKMANEND")' varName='PRM' varValue='prm' />
 a=Trim(a)
 //alert("END="+a)
 if ( a=='1')
 {
  parent.hd.location.replace("w4repback.jsp?JB="+GetJB())
  clearTimeout(t) 
  return 
 }

 t=setTimeout("ShowProt()",3000)
}

function OnLoad()
{
 var prm="w4mrkmanrep.OnLoad"
 t=setTimeout("ShowProt()",3000)
}

</script>
</head>

<body onLoad='OnLoad()' >

<div id="divprot" align="center" > 

<m:if expr='$G(%ARG("SHOW"))=1'>
 <m:exec expr='J ^W4MRKMAN(JB,$G(%ARG("MEDAT")),$G(%ARG("ADDAT")))' />
</m:if>
</div> 

<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
</m:session>

</body>
</html>


















































































































































































