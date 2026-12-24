<html>
<head>
<!-- ----------------------- w4mvtbp.jsp ----------------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr="D ^%W1ARG,^W3CSS,^W4CSS" /> 

<script>
<%@ include file="w1prcg.jsp" %>

function PageDown()
{
  window.frames[1].scrollBy(1,520)
} 

function PageUp()
{
  window.frames[1].scrollBy(1,-520)
} 

function Back()
{
 <m:if expr='$G(%ARG("PROT"))'>
  BackHref("HRFB")
  return
 </m:if>

 parent.ifrHide("MUST")
}

function ChangeCursor(El)
{
  El.style.cursor="pointer"
} 

function OnLoad()
{
 var fr=document.getElementById("ifrtbl")
 fr.style.width="60%"
 fr.style.left="20%"

 fr.style.height="600px"
 fr.style.top="100px"

 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
 frsrc(fr)
}

function frsrc(fr)
{
 fr.src="w4mvtbpr.jsp?JB="+GetJB()+"&FIRST=1&DT=<m:out expr='$G(%ARG("DT"))' />"
}

</script>
</head>

<body onLoad='OnLoad()' >

<iframe name="tbl" id="ifrtbl" class="ifr" ></iframe>
<m:exec expr='D KB^W4MVTBPR($G(%ARG("DT")))' />

</m:session>
</body>
</html>



























