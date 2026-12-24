<html>
<!-- -------------------- w4dspm.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG I $G(%ARG("FIRST")) D KILL^%W1PRM("DSPMCUR")' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4DSPM")' />
</m:if>
<m:exec expr='D ^W3CSS' />

<head>
<script>
<%@ include file="w1procg.jsp" %>
<%@ include file="w4procl.jsp" %>
<%@ include file="w4sort.jsp" %>

function OnClickTr(spk) 
{
 var prm="w4dlkm.OnclickTr-c;"+spk
 var c=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("DLSPCUR",PRM) W 1' varName='PRM' varValue='prm' />

 var hrf=HrefWithoutFirst(self)
 //alert("hrf="+hrf)
 var prm="w4spkm.OnclickTr;"+escape(hrf)

 SaveScrollY(self,"SCRY")

 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("HRFDM",PRM) W 1' varName='PRM' varValue='prm' />
 var to="w4dspp.jsp?JB="+GetJB()+"&MEDAT=<m:out expr='$G(%ARG("MEDAT"))' />&ADDAT=<m:out expr='$G(%ARG("ADDAT"))' />&MESPK="+spk+"&ADSPK="+spk+"&SHOW=1"
 //alert("to="+to)
 //self.location.replace(to)
 ShowIfr("ifr",to)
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
  <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">

     <span style="color:white"><m:out expr='$$H2U^%L1FRM($$^W3MSDG($$GET^%W1PRM("MSD")))' /> : </span>
     <m:out expr='$$^%W1DICT("CUSTOMSCONCREPORT")' />

   </td>
  </tr>
  </table>
 </div>

 <m:exec expr='D ^W4DSPM' />

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
 <iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
</body>
</m:session>
</html>


















































































































































































