<html>
<!-- -------------------- w4zoomrep.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG' />

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4ZOOMREP")' />
</m:if>
<m:exec expr='S EEFROM="W4ZOOMREP" D ^W3CSS D:$G(%ARG("MSD")) PUT^%W1PRM("MSD",%ARG("MSD"))' /> 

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
   self.location.replace("w4zoom.jsp?JB="+GetJB()+"&MSD=<m:out expr='$G(%ARG("MSD"))' />")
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
     <m:out expr='$$^%W1DICT("FILECREATINGFORZOOM")' />

   </td>
  </tr>
  </table>
  <br />
  <m:exec expr='D ^W4ZOOM($G(%ARG("MEDAT")),$G(%ARG("ADDAT")))' />

 </div>
 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































