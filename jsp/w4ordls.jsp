<html>
<head>
<title>Order List</title>
<!-- ----------------------- w4ordls.jsp ----------------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr="D ^%W1ARG,^W4CSS" /> 

<m:if expr='$G(%ARG("FIRST"))' > 
 <m:exec expr='D IN^W4ORDLS' /> 
</m:if>

<script>
<%@ include file="w1proc.jsp" %>

function PageDown()
{
  window.frames[1].scrollBy(1,500)
}

function PageUp()
{
  window.frames[1].scrollBy(1,-500)
}

function Back()
 {
   var prm="w4ordls.Back"
   if ( BackHref("HREFLS") ) return

   <m:if expr='$$POS^W4MTAW' >
    var to=GoHome4()
    self.location.replace(to)
    return 
   </m:if>

   self.location.replace("w4hzgsh.jsp?JB="+GetJB()+"&MLZR=<m:out expr='$$GET^%W1PRM("MLZR")' />&NEW=1")
 }

function OnLoad()
{
 var fr=document.getElementById("ifrtbl")
 fr.style.width="98%"
 fr.style.height="<m:out expr='$$^W4KF(520)'/>px"
 fr.style.top="<m:out expr='$$^W4KF(200)'/>px"
 fr.style.left="1%"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"

 frsrc(fr)
}

function frsrc(fr)
{
 var to="w4ordlstb.jsp?JB="+GetJB()+"&FIRST=1"
 to=to+"&MYORDERS=<m:out expr='$G(%ARG("MYORDERS"))'/>&MGR=<m:out expr='$G(%ARG("MGR"))' />"
 fr.src=to
}

function OnUnload()
{
}

</script>
</head>

<body onLoad="OnLoad()" onUnload="OnUnload()" >

<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
<iframe name="cwindow" id="ifrtbl" class="ifr"></iframe>
<m:exec expr="D HEADER^W4ORDLS" />

</m:session>
</body>
</html>



























