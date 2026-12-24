<html>
<!-- -------------------- w4dlkm.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG I $G(%ARG("FIRST")) D KILL^%W1PRM("DLKMCUR")' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4DLKM")' />
</m:if>
<m:exec expr='D ^W3CSS' />

<head>
<script>
<%@ include file="w1procg.jsp" %>
<%@ include file="w4procl.jsp" %>
<%@ include file="w4sort.jsp" %>
<%@ include file="w4mdb.jsp" %>

function OnClickTr(lkh) 
{
 var prm="w4dlkm.OnclickTr-c;"+lkh
 var c=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("DLKMCUR",PRM) W 1' varName='PRM' varValue='prm' />

 var hrf=HrefWithoutFirst(self)
 //alert("hrf="+hrf)
 var prm="w4dlkm.OnclickTr;"+escape(hrf)

 SaveScrollY(self,"SCRY")

 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("HRFDM",PRM) W 1' varName='PRM' varValue='prm' />
 var to="w4dlkp.jsp?JB="+GetJB()+"&MEDAT=<m:out expr='$G(%ARG("MEDAT"))' />&ADDAT=<m:out expr='$G(%ARG("ADDAT"))' />&MELKH="+lkh+"&ADLKH="+lkh+"&ASONLY=<m:out expr='$G(%ARG("ASONLY"))' />&SHOW=1"
 //alert("to="+to)
 //self.location.replace(to)
 ShowIfr("ifr",to)
 return;
}

function Print()
{
 GetId("TblCust").style.width="100%"
 GetId("divbut1").style.display="none"
 GetId("divbut2").style.display="none"
 GetId("excel").style.display="none"
 self.print()

 setTimeout(function(){Back()},PRINTDELAY)
}

function Back()
{
  self.location.replace("w4dlkmask.jsp?JB="+GetJB())
}

function OnLoad()
{
 SetScrollY("SCRY")
}

</script>
</head>
<body onLoad="OnLoad()" onMouseDown="ifrHide('MUST','ifr')" >
 <div align="center">
<m:exec expr='D ^%W1HD("CUSTOMSCONCREPORT")' />
 </div>

 <m:exec expr='D ^W4DLKM' />

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
 <iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
</body>
</m:session>
</html>


















































































































































































