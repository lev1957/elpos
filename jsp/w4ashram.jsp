
<html>
<!--  ----------- w4ashram.jsp ------------- -->      
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<title>Back office</title>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG K:$G(%ARG("NEW"))!$G(%ARG("FIRST")) JB,%ARG("JB")' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4ASHRAM")' />
</m:if>
<m:exec expr='D INIT^W4ASHRAM' /> 

<script>

<%@ include file="w1procg.jsp" %>

function Exit()
{
  self.close()
  return 
}

function CrCardPayment()
{
 var hrf=HrefWithoutFirst(self)
 PutHrf("HRFA",hrf)
 var to="w4pay.jsp?JB="+GetJB()+"&VT=3&VZ=SUM&FIRST=1"
 self.location.replace(to)
}

function Send2Shva()
{
 var hrf=HrefWithoutFirst(self)
 //alert("hrf="+hrf)
 PutHrf("HRFS",hrf)
 self.location.replace("w4crtrm.jsp?JB="+GetJB()+"&FIRST=1")
}

function ShvaReports()
{
 var hrf=HrefWithoutFirst(self)
 PutHrf("HRFS",hrf)
 self.location.replace("w4shv.jsp?JB="+GetJB()+"&FIRST=1")
}

function ServiceProgramms()
{
 ShowPsw('PSWSRV')
}

function ShowPsw(lvl)
{
 noIfrHide=0;
 var fr=document.getElementById("ifr")
 var to="w4chkpsw.jsp?JB="+GetJB()+"&LVL="+lvl
 fr.src=to
 //alert("src="+fr.src)
 fr.style.left="450px"
 fr.style.width="320px"
 fr.style.height="450px"
 fr.style.top="60px"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function PswOk(lvl)
{
 //alert("PswOk.lvl="+lvl)
 self.location.replace("w4ashrsrv.jsp?JB="+GetJB())
}

function ShowCSRFilm()
{
 var hrfm=self.location.href 
 PutHrf("HRFM",hrfm)
 self.location.replace("w4serkup.jsp?JB="+GetJB()+"&FIRST=1")
}

function LoadPrintProgramms()
{
 var prm="w4opt.LoadPrintProgramms"
 var a=<m:serverExec expr='D ^W4RLD W 1' varName='PRM' varValue='prm' />
 MsgI("DONE")
}

function OnLoad()
{
 IfrUrClear()
 //alert("mainsite="+MainSite())
 //alert("JB="+GetJB())
}


</script>

</head>

<body onLoad="OnLoad()" >

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

 <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">
    <m:out expr='$$H2U^%L1FRM($$^W3MSDG(MSD))' /> : 
    <m:out expr='$$^%W1DICT("MAINMENU")' />
   </td>
  </tr> 
 </table>
 <m:exec expr='D ^%W1WEBMN("ASHRAM")' />
</m:session>

</body> 
</html>


















































































