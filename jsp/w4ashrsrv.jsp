
<html>
<!--  ----------- w4ashrsrv.jsp ------------- -->      
<head>
<title>Service Programms</title>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG' /> 
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4SERVICE")' />
</m:if>
<m:exec expr='D ^W3CSS I +$G(MSD)=0 S MSD=$$GET^%W1PRM("MSD")' /> 
<m:exec expr='I $G(%ARG("MSD")) D PUT^%W1PRM("MSD",%ARG("MSD"))' /> 

<script>

<%@ include file="w1procg.jsp" %>

function SaveBack()
{
 SaveScrollY(self,"W4ASHR")
 PutHrf("HRFB-S",HrefWithoutFirst(self))
 PutHrf("REFBACK-S",HrefWithoutFirst(self))
}

function ChangePasswordShva()
{
 SaveBack()
 self.location.replace("w4shvpsw.jsp?JB="+GetJB())
}

function GetShvaParam()
{
  MsgI("GETSHVAPARAMETERS")
  var prm="w4opt.GetShvaParam"
  var a=<m:serverExec expr='W $$GETPARAM^W4OPT' varName='PRM' varValue='prm' />
   a=Trim(a)
   var msg
   MsgI(a)
 }

function Parameters()
{
 SaveBack()
 self.location.replace("w4lkhprm.jsp?JB="+GetJB())
}

function MgrPrm()
{
 SaveBack()
 self.location.replace("w4ashrmgr.jsp?JB="+GetJB())
}

function DatabaseSaving()
{
 SaveBack()
 self.location.replace("w4backupn.jsp?JB="+GetJB()+"&MSD=<m:out expr='$G(MSD)' />&FIRST=1")
}

function Passwords()
{
  var hrf=HrefWithoutFirst(self)
  PutHrf("HRFPRMDEF",hrf)
  var to="w4prmdef.jsp?JB="+GetJB()+"&SCRN=W4PSWASH&HD=PASSWORDSDEFINITION"
  self.location.replace(to)
}

function CheckPrinters()
{
 //if (Dis()) return
 var prm="w4ashrsrv.CheckPrinters"
 var a=<m:serverExec expr='D CHECKPRN^W4SERV W 1' varName='PRM' varValue='prm' />
 MsgI("DONE")
}

function Exit()
{
 self.location.replace("w4ashram.jsp?JB="+GetJB())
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
    <m:out expr='$$^%W1DICT("SERVICEPROGRAMMS")' />
   </td>
  </tr> 
 </table>

  <m:exec expr='D ^%W1WEBMN("ASHRSRV")' />
</m:session>

</body> 
</html>


















































































