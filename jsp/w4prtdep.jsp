<html>
<!-- -------------------- w4prtdep.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4DEPPRT")' />
</m:if>
<m:exec expr='D ^W3CSS,^W4CSS,^%W1ARG' />

<head>
<script>
<%@ include file="w1procg.jsp" %>

var elold=null 

function ShowOrd(ord,el)
{
  if ( elold !== null ) elold.style.border=""
  el.cells[0].style.border="2px brown solid"
  elold=el.cells[0]
  
  var to="w4ordvw.jsp?JB="+GetJB()+"&ORD="+ord+"&FIRST=1"

  CallIfr(to,"ifr",self,10,"98%","98%","1%","1%")
}

function Print()
{
 GetId("close1").style.display="none"
 GetId("close2").style.display="none"
 self.print()
 Sleep(2)
 GetId("close1").style.display=""
 GetId("close2").style.display=""
}


function Close()
{
  parent.ifrHide('MUST','ifr')
}

function OnLoad()
{
}

</script>
</head>

<body onLoad="OnLoad()" onMouseDown="ifrHide('MUST','ifr')">
 <m:exec expr='D ^W4PRTDEP($G(DEP),$G(PRT),$G(DT1),$G(DT2))' />

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>

</body>
</m:session>
</html>


















































































































































































