<html>
<!-- -------------------- w4mailz.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4BO")' />
</m:if>

<m:exec expr='S:+$G(MSD)=0 MSD=$$GET^%W1PRM("MSD")' />
<m:exec expr='S EEFROM="W4MAILZ" D ^W3CSS D:$G(%ARG("MSD")) PUT^%W1PRM("MSD",%ARG("MSD"))' /> 

<script>

<%@ include file="w1proc.jsp" %>

function Show()
{
 var dat=GetVl("DAT")
 var to="w4mailzvw.jsp?JB="+GetJB()+"&DAT="+dat
 CallIfr(to,"ifr",self,10,"40%","80%","30%","15%")
 //alert("dat="+dat)
} 

function Send()
{
 var dat=GetVl("DAT")
 //alert("dat="+dat)
 var prm="w4mailz.Send;"+dat
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D ^W4MAILZ(JB,+PRM) W 1' varName='PRM' varValue='prm' />
 
 MsgA("SENDED")
}

function Back()
{
   BackHref("HRFM",parent)
} 

function OnLoad()
{
}

</script>
</head>

<body onLoad='OnLoad()' >

 <div align="center">

  <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">

     <span style="color:white"><m:out expr='$$H2U^%L1FRM($$^W3MSDG($G(MSD)))' /> : </span>
     <m:out expr='$$^%W1DICT("SENDZMAIL")' />

   </td>
  </tr>
  </table>

 <m:if expr='$G(%ARG("WAIT"))' >
  <table style="direction:<m:out expr='$$^%W1DIR' />;font-size:<m:out expr='$$^W3FSZ(14)' />"><tr><td><m:out expr='$$^%W1DICT("WAIT")' /></td></tr></table>
 </m:if>

 <m:if expr='+$G(%ARG("WAIT"))=0' >
 <br>
 <table dir="<m:out expr="$$^%W1DIR" />" border="0" width="50%" style="font-size:<m:out expr='$$^W3FSZ(12)' />">
   <tr>
      <td dir="LTR""><m:exec expr='D SELDAT^W4COPYZ' /> </td>
      <td>&nbsp;</td>
      <td><m:exec expr='D ROUNDBUT^%W1JS("show",$$^%W1DICT("SHOW"),"Show()","color:blue","wh,22")' /></td>
      <td><m:exec expr='D ROUNDBUT^%W1JS("sbm",$$^%W1DICT("SEND"),"Send()","color:green","wh,22")' /></td>
      <td><m:exec expr='D ROUNDBUT^%W1JS("backid",$$^%W1DICT("BACK"),"Back()","color:red","wh,22")' /></td>
   </tr> 

  </table>
 </m:if>
 </div>
 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































