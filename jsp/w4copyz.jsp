<html>
<!-- -------------------- w4copyz.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4BO")' />
</m:if>

<m:exec expr='S:+$G(MSD)=0 MSD=$$GET^%W1PRM("MSD")' />
<m:exec expr='S EEFROM="W4COPYZ" D ^W3CSS D:$G(%ARG("MSD")) PUT^%W1PRM("MSD",%ARG("MSD"))' /> 
<%@ include file="w3dhtml.jsp" %>

<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="w3calc.jsp" %>

function Submit()
{
   var hrf=HrefWithoutFirst(self)
   PutHrf("REPBACK",hrf)

   var to="w4copyzrep.jsp?JB="+GetJB()+"&MSD=<m:out expr='$G(MSD)' />"
   to=to+"&DAT="+GetVl("DAT")+"&FIRST=1&SHOW=1"
   to=to+"&OPT="+GetVl("selopt")
   to=to+"&TELMENU=<m:out expr='$G(%ARG("TELMENU"))' />"

   //document.writeln("<div dir='<m:out expr='$$^%W1DIR' />' style='text-align:center;font-size:12pt;<m:out expr='$$FONTFM^W3CSS' />' ><m:out expr='$$^%W1DICT("WAIT")' /><\/div>")
   //alert("to="+to)
   var fr=GetId("ifr")
   fr.style.width="64%"
   fr.style.height="80%"
   fr.style.top="100px"
   fr.style.left="18%"

   fr.src=to
   fr.style.backgroundColor="white"
   fr.style.visibility="visible"
}

function Send()
{
 var dat=GetVl("DAT")
 var prm="w4mailz.Send;"+dat
 MsgI("WAIT")
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D ^W4MAILZ(JB,+PRM) W 1' varName='PRM' varValue='prm' />
 
 MsgI("SENDED")
}    

function Back()
{
   <%@ include file="w4prsmnback.jsp" %>

   BackHref("HRFM",parent)
} 

function OnLoad()
{
}

</script>
</head>

<body onLoad='OnLoad()' >

 <div align="center">
 <m:exec expr='D ^%W1HD("COPYZREPORT")' />

 <m:if expr='$G(%ARG("WAIT"))' >
  <table style="direction:<m:out expr='$$^%W1DIR' />;font-size:<m:out expr='$$^W3FSZ(14)' />"><tr><td><m:out expr='$$^%W1DICT("WAIT")' /></td></tr></table>
 </m:if>

 <m:if expr='+$G(%ARG("WAIT"))=0' >
 <br>
 <table dir="<m:out expr="$$^%W1DIR" />" border="0" width="50%" style="font-size:<m:out expr='$$^W3FSZ(12)' />" >
  <m:if expr='+$G(%ARG("TELMENU"))=0'>
   <tr>
      <td width="6%" align="center"><img id="calcid" src="w3calc.jpg" alt="Calculator" onClick="BOCalc('','','1')" style="cursor:pointer" /></td>
      <td dir="LTR""><m:exec expr='D SELDAT^W4COPYZ' /> </td>
      <td dir="LTR""><m:exec expr='D SELOPT^W4COPYZ' /> </td>
      <td><m:exec expr='D ROUNDBUT^%W1JS("sbm",$$^%W1DICT("SHOW"),"Submit()","color:green","wh,22")' /></td>
      <m:if expr='$$MAILZ^W4PRM' >
       <td><m:exec expr='D ROUNDBUT^%W1JS("send",$$^%W1DICT("SEND2MAIL"),"Send()","color:blue","wh,22,,120")' /></td>
      </m:if>
      <td><m:exec expr='D ROUNDBUT^%W1JS("backid",$$^%W1DICT("BACK"),"Back()","color:red","wh,22")' /></td>
   </tr> 
   </m:if>

   <m:if expr='+$G(%ARG("TELMENU"))'>
   <tr>
      <td dir="LTR"" colspan="3" align="center" ><m:exec expr='D SELDAT^W4COPYZ' /> </td>
   </tr> 
   <tr>
      <td colspan="3">&nbsp;</td>
   </tr> 
   <tr>
      <td align="center"><input type="button" value="<m:out expr='$$^%W1DICT("SHOW")' />" style="color:green" onClick="Submit()" /></td>
      <td>&nbsp;</td>
      <td align="center"><input type="button" value="<m:out expr='$$^%W1DICT("BACK")' />" style="color:red" onClick="Back()" /></td>
   </tr> 
   </m:if>

  </table>
 </m:if>

 </div>
 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
 <iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































