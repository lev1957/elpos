<html>
<head>
<!-- ---------- w3pic.jsp -------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr="D ^W3CSS" />
<script>
var vert=0
var int=null
function OnLoad()
{
 if (int !==null) clearInterval(int)
 vert=vert+10
 var fr=document.getElementById("ifr")
 cd=743+""
 var pic=<m:serverExec expr='S JB=1426,A=$$GETPIC^W3ENTER(CD) W $P(A,"~",2)' varName='CD' varValue='cd' />
 //alert("pic="+pic)
 var img="<img src='"+pic+"' />"
 var vert1=vert+"px"
 //alert("vert1="+vert1+"  img="+img)
 fr.style.top=vert1
 tb=document.getElementById("tb")
 var hg=tb.clientHeight
 //alert("hg="+hg)
 if (vert<hg)
 {
  fr.innerHTML=img
  fr.style.left=20
  fr.style.width="250px"
  fr.style.height="167px"
  fr.style.visibility="visible"
  int=setInterval("OnLoad()",10)
  window.scrollBy(0,10)
 } 
 else
 {
  //fr.innerHTML="<input type='text' />"
  fr.innerHTML="<img src='"+pic+"' width='20px' height='20px' />"
  fr.style.top=(hg-10)+"px"
  fr.style.left="10px"
  fr.style.height="20px"
  fr.style.width="60px"
  fr.style.visibility="visible"
  clearInterval(int);
  cmd='fr=document.getElementById("ifr");fr.innerHTML="<input type=\'text\' size=\'5\' />"'
  setTimeout(cmd,300)
 }
}
</script>
</head>
<body onLoad="OnLoad()">
<!-- --
<iframe name="cwindow" id="ifr" class="ifr"></iframe>
-->
<div name="ipic" id="ifr" class="ifr"></div>
<table border=1 id="Tb">
<tr><td>fasdfas</td><td>sdgsdfg</td></tr>
<tr><td>fasdfas</td><td>sdgsdfg</td></tr>
<tr><td>fasdfas</td><td>sdgsdfg</td></tr>
<tr><td>fasdfas</td><td>sdgsdfg</td></tr>
<tr><td>fasdfas</td><td>sdgsdfg</td></tr>
<tr><td>fasdfas</td><td>sdgsdfg</td></tr>
</m:session>
</body>
</html>






