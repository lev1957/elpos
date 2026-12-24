
<html>
<!--  ----------- w4lkhsys.jsp ------------- -->      
<head>
<title>Queries And Reports</title>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S EEFROM="W4LKHSYS" D ^%W1ARG' /> 
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4LKHSYS")' />
</m:if>
<m:exec expr='S EEFROM="W4LKHSYS" D ^W3CSS' /> 
<m:exec expr='S EEFROM="W4LKHSYS" I +$G(MSD)=0 S MSD=$$GET^%W1PRM("MSD")' /> 
<m:exec expr='S EEFROM="W4LKHSYS" I $G(%ARG("MSD")) D PUT^%W1PRM("MSD",%ARG("MSD"))' /> 

<script>

<%@ include file="w1procg.jsp" %>
<%@ include file="w4lkhhot.jsp" %>


function MyAddress()
{
 MsgA("MYADDRESSIS","<m:out expr='%REM' />")
}

function SaveBack()
{
 PutHrf("HRFBACK-S",HrefWithoutFirst())
}

function CSRParameters()
{
 SaveBack()
 self.location.replace("w4csrprm.jsp?JB="+GetJB())
}

function AccountPrintersDefinition()
{
 SaveBack()
 self.location.replace("w4sp.jsp?JB="+GetJB()+"&GLOB=W4MDPK&SCR=W4MDPK&FIRST=1")
}

function DevicesDefinition()
{
 SaveBack()
 self.location.replace("w4sp.jsp?JB="+GetJB()+"&SCR=W4DEV&GLOB=[W4MAIN]TMPDEV&FIRST=1")
}

function DownHeaderDefinition()
{
 SaveBack()
 self.location.replace("w4kotd.jsp?JB="+GetJB())
}

function HashavshevetParameters()
{
 SaveBack()
 self.location.replace("w4prmhsv.jsp?JB="+GetJB())
}

function SrvPrm()
{
 SaveBack()
 self.location.replace("w4lkhsrv.jsp?JB="+GetJB())
}

function AhMam()
{
 SaveBack()
 self.location.replace("w4ahmam.jsp?JB="+GetJB()+"&MSD=<m:out expr='$G(MSD)' />&FIRST=1")
}

function CustSrvPrm()
{
 SaveBack()
 self.location.replace("w4custsrvprm.jsp?JB="+GetJB()+"&MSD=<m:out expr='$G(MSD)' />&FIRST=1")
}

function Back(opt)
{
  BackHref("HRFB")
}

function OnLoad()
{
}


</script>

</head>

<body class="bodybg" onLoad="OnLoad()" >

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

 <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">
    <span style="color:white"><m:out expr='$$H2U^%L1FRM($$^W3MSDG(MSD))' /> : </span>
    <m:out expr='$$^%W1DICT("SYSTEMPARAMETERS")' />
   </td>
  </tr> 
 </table>

  <m:exec expr='D ^%W1WEBMN("LKHSYS")' />
</m:session>

</body> 
</html>


















































































