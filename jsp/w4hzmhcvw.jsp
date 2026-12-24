<html>
<!-- -------------------- w4hzmhcvw.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS' />

<script>

<%@ include file="w1proc.jsp" %>

function Back()
{
 BackHref("HRFBC")
} 

function Print()
{
 var divbut=GetId("divbut")
 if ( divbut !== null && divbut !== undefined )
  { divbut.style.visibility="hidden" }

 self.print()
 setTimeout(function(){Back()},PRINTDELAY)
} 

function Edit(Nom)
{
 self.location.replace("w4hzmhc.jsp?JB="+GetJB()+"&NOM="+Nom+"&FIRST=1")
}

function NewDoc(Nom)
{
 self.location.replace("w4hzmhc.jsp?JB="+GetJB()+"&NOM="+Nom+"&NEWDOC=1&FIRST=1")
}

function Delete(Nom)
{
 var sure=confirm(Txt4Msg("AREYOUSURE"))
 if (!sure) return;

 var prm="w4hzmhcvw.Delete;"+Nom
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$DELETE^W4HZMHCV(PRM)' varName='PRM' varValue='prm' />
 MsgA("DONE")
 
 Back()

}

function OnLoad()
{
 <m:if expr='$G(%ARG("PRINT"))' >
  Print()
 </m:if>
}

</script>
</head>

<body onLoad='OnLoad()' >

<div align="center">
 <m:if expr='$$^%L1ZOS(10,$$WEBL^W3MAIN_"w4logo"_$$GET^%W1PRM("MSD")_".jpg")<0'>
  <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">
     <span style="color:white"><m:out expr='$$H2U^%L1FRM($$MYNAME^W4KOTHSB)' /></span>
   </td>
  </tr>
  </table>
 </m:if>

 <m:if expr='$$^%L1ZOS(10,$$WEBL^W3MAIN_"w4logo"_$$GET^%W1PRM("MSD")_".jpg")>-1'>
  <span align="right"><img src="<m:out expr='$$WEB^W3MAIN' />w4logo<m:out expr='$$GET^%W1PRM("MSD")' />.jpg" /></span>
 </m:if>

  <m:exec expr='D ^W4HZMHCV' />
  <br />
 </div>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































