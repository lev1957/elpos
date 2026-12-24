<html>
<!-- -------------------- w4dpraon.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG I $G(%ARG("FIRST")) D KILL^%W1PRM("PRAONCUR")' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4DPRAON")' />
</m:if>
<m:exec expr='D ^W3CSS' />

<head>
<script>
<%@ include file="w1proc.jsp" %>
<%@ include file="w4procl.jsp" %>

function Submit()
{
 self.location.replace("w4dpraon.jsp?JB="+GetJB()+"&MEDAT="+Dat("MEDAT")+"&ADDAT="+Dat("ADDAT")+"&LKH="+GetVl("custcd"))
}

function OnClickTr(sh,lkh,cb) 
{
 var prm="w4dpraon.OnclickTr-c;"+sh
 var c=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("PRAONCUR",PRM) W 1' varName='PRM' varValue='prm' />

 PutHrf("HRFCB",HrefWithoutFirst(self))

 SaveScrollY(self,"SCRY")

 var to="w4lcbcr.jsp?JB="+GetJB()+"&LKH="+lkh+"&NOM="+cb+"&SHOW=1"
 //alert("to="+to)
 self.location.replace(to)
 return;
}

function Print()
{
 GetId("divbut").style.visibility="hidden"
 self.print()

 setTimeout(function(){Back()},PRINTDELAY)
}

function Back()
{
 <%@ include file="w4prsmnback.jsp" %>
 if ( BackHref("HRFB") ) return
 self.location.replace("w4custrep.jsp?JB="+GetJB())
}

function OnLoad()
{
 SetScrollY("SCRY")
}

</script>
</head>
<body onLoad="OnLoad()" >
 <div align="center">
  <m:exec expr='D ^%W1HD("PRAONREPORT")' />
 </div>

 <m:exec expr='D ^W4DPRAON' />
 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</body>
</m:session>
</html>


















































































































































































