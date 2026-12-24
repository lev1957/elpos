<html>
<!-- ----------- w4crtrm.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W4CRTRM" D ^%W1ARG,^W4CSS,INIT^W4CRTRM' />

<script>
<%@ include file="w1procg.jsp" %>

function PswOk()
{
  ShowMovements1()
}

function ShowMovements()
{
   <m:if expr='$$PAPJ^W4PRM'>
    noIfrHide=0;
    var fr=document.getElementById("ifr")
    var to="w4chkpsw.jsp?JB="+GetJB()+"&LVL=5"
    fr.src=to
    fr.style.left="42%"
    fr.style.width="300px"
    fr.style.height="580px"
    fr.style.top="180px"
    fr.style.backgroundColor="white"
    fr.style.visibility="visible"
    return 
   </m:if>
   ShowMovements1()
}

function ShowMovements1()
{
   var hrf=HrefWithoutFirst(self)
   PutHrf("REPBACK",hrf)
   var to="w4repshv.jsp?JB="+GetJB()+"&ASM=&FIRST=1"
   CallIfr(to,"ifr",self,1000,"90%","90%")
}

function Send()
{
 <m:if expr='$$^W4ELPOS'>
 PutHrf("HRFS","w4bo.jsp?JB="+GetJB())
 </m:if>

 <m:if expr='$$^W4ASHRAM'>
 PutHrf("HRFS","w4ashram.jsp?JB="+GetJB())
 </m:if>
 
 GetId("wait").style.display="block"

 var to="w4crtrn.jsp?JB="+GetJB()+"&FIRST=1&ASKCOPY=<m:out expr='+$G(%ARG("ASKCOPY"))' />"
 self.location.replace(to)
}

function Back()
{
 <%@ include file="w4prsmnback.jsp" %>
 if ( BackHref("HRFB") ) return 

 var hrf="w4bo.jsp?JB="+GetJB()
 self.location.replace(hrf)
}

function OnLoad()
{
} 
</script>

</head>
<body onLoad='OnLoad()' >
 <m:exec expr='D ^%W1HD("SEND2SHVA")' />
 
 <m:exec expr='D ^W4CRTRM' />

 <iframe name="ifr" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


