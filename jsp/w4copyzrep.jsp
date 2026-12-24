<html>
<!-- -------------------- w4copyzrep.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG' />

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4CPZREP")' />
</m:if>
<m:exec expr='D ^W3CSS D:$G(%ARG("MSD")) PUT^%W1PRM("MSD",%ARG("MSD"))' /> 

<script>

<%@ include file="w1proc.jsp" %>

function Print2Big()
{
 
   var divbut=GetId("divbut")

   if ( divbut !== null && divbut !== undefined ) 
    { divbut.style.visibility = "hidden" }

   self.print()
}  

function Print2Small()
{
 var prm='w4copyzrep.Print;<m:out expr='$G(%ARG("DAT"))' />;<m:out expr='$G(%ARG("OPT"))' />'
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PRINT^W4COPYZ(PRM) W 1' varName='PRM' varValue='prm' />

 MsgA("REPORTSENDED2PRINTER")
} 

function Back()
{
  // self.location.replace("w4copyz.jsp?JB="+GetJB()+"&IND=<m:out expr='$P($G(%ARG("DAT")),";",2)' />")
  parent.ifrHide('MUST')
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

     <span style="color:white"><m:out expr='$$H2U^%L1FRM($$^W3MSDG($$GET^%W1PRM("MSD")))' /> : </span>
     <m:out expr='$$^%W1DICT("COPYZREPORT")' />

   </td>
  </tr>
  </table>
  <br />

 <m:if expr='+$G(%ARG("NOBUT"))=0'>
 <div id="divbut">
  <table dir="<m:out expr='$$^%W1DIR' />">
   <tr>
      <td width="90%" >&nbsp;</td>
      <td><m:exec expr='D ROUNDBUT^%W1JS("print0",$$^%W1DICT("PRINT2BIG"),"Print2Big()","color:green;font-weight:bold","wh,22,,190")' /></td>
      <td width="4%" >&nbsp;</td>
      <m:if expr='$$PRINTCSR^W4COPYZ' >
       <td><m:exec expr='D ROUNDBUT^%W1JS("print1",$$^%W1DICT("PRINT2SMALL"),"Print2Small()","color:green;font-weight:bold","wh,22,,190")' /></td>
      </m:if>
      <td width="4%" >&nbsp;</td>
      <td><m:exec expr='D ROUNDBUT^%W1JS("back0",$$^%W1DICT("BACK"),"Back()","color:red;font-weight:bold","wh,22,,80")' /></td>
   </tr>
  </table>
 </div>
</m:if>

  <m:exec expr='D ^W4COPYZ($G(%ARG("DAT")))' />

 <m:if expr='+$G(%ARG("NOBUT"))=0'>
 <div id="divbut">
  <table dir="<m:out expr='$$^%W1DIR' />">
   <tr>
      <td width="90%" >&nbsp;</td>
      <td><m:exec expr='D ROUNDBUT^%W1JS("print",$$^%W1DICT("PRINT2BIG"),"Print2Big()","color:green;font-weight:bold","wh,22,,190")' /></td>
      <td width="4%" >&nbsp;</td>
      <m:if expr='$$PRINTCSR^W4COPYZ' >
       <td><m:exec expr='D ROUNDBUT^%W1JS("print",$$^%W1DICT("PRINT2SMALL"),"Print2Small()","color:green;font-weight:bold","wh,22,,190")' /></td>
      </m:if>
      <td width="4%" >&nbsp;</td>
      <td><m:exec expr='D ROUNDBUT^%W1JS("back",$$^%W1DICT("BACK"),"Back()","color:red;font-weight:bold","wh,22,,80")' /></td>
   </tr>
  </table>
 </div>
</m:if>

 <iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
</m:session>
</body>
</html>


