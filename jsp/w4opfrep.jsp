<html>
<!-- -------------------- w4opfrep.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG' />

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4OPFREP")' />
</m:if>
<m:exec expr='S EEFROM="W4OPFREP" D ^W3CSS D:$G(%ARG("MSD")) PUT^%W1PRM("MSD",%ARG("MSD"))' /> 

<script>

<%@ include file="w1proc.jsp" %>

function Print()
{
   var divbut=GetId("divbut")

   if ( divbut !== null && divbut !== undefined ) 
    { divbut.style.visibility = "hidden" }

   self.print()
   setTimeout(function(){Back()},PRINTDELAY)
} 

function Back()
{
   self.location.replace("w4opf.jsp?JB="+GetJB()+"&MSD=<m:out expr='$G(%ARG("MSD"))' />")
} 

function OnLoad()
{
 <m:if expr='+$G(%ARG("SHOW"))=.5'>
  GetId("divwork").style.top="160px"
  GetId("divwork").style.left="<m:out expr='$$^W4KF(120)' />px"
  GetId("divwork").style.visibility="visible"

  CompReport("W4OPF")
 </m:if>
}

</script>
</head>

<body onLoad='OnLoad()' >

 <div align="center" id="divwork" style="position:absolute;top=0;visibility:hidden">
  <input type="text" id="work" size="<m:out expr='$$^W4WORKSZ' />">
 </div>

 <div align="center">

  <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">

     <span style="color:white"><m:out expr='$$H2U^%L1FRM($$^W3MSDG($$GET^%W1PRM("MSD")))' /> : </span>
     <m:out expr='$$^%W1DICT("FILECREATINGFORTAXESCONTROL")' />

   </td>
  </tr>
  </table>
  <br />

  <m:if expr='+$G(%ARG("SHOW"))=.5'>
   <m:exec expr='J ^WO1M(JB,$G(%ARG("MEDAT")),$G(%ARG("ADDAT")))' />
  </m:if>

  <m:if expr='+$G(%ARG("SHOW"))=1'>
   <m:exec expr='D ^WO1REP' />
  </m:if>

 </div>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































