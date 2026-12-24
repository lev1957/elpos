<html>
<!-- -------------------- w4gap.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4BO")' />
</m:if>

<m:exec expr='S:+$G(MSD)=0 MSD=$$GET^%W1PRM("MSD")' />
<m:exec expr='S EEFROM="W4OPF" D ^W3CSS D:$G(%ARG("MSD")) PUT^%W1PRM("MSD",%ARG("MSD"))' /> 

<script>

<%@ include file="w1proc.jsp" %>

function Submit()
{
   if ( DatVld("MEDAT")===false ) return ; 
   if ( DatVld("ADDAT")===false ) return ; 

   PutHrf("REPBACK",self.location.href)
   var to="w4gaprep.jsp?JB="+GetJB()+"&MSD=<m:out expr='$G(MSD)' />&MEDAT="+Dat("MEDAT")+"&ADDAT="+Dat("ADDAT")+"&FIRST=1&SHOW=1"
   document.writeln("<div dir='<m:out expr='$$^%W1DIR' />' style='text-align:center;font-size:12pt;<m:out expr='$$FONTFM^W3CSS' />' ><m:out expr='$$^%W1DICT("WAIT")' /><\/div>")

   self.location.replace(to)
} 

function Back()
{
   if (BackHref("HRFB")) return
   parent.location.replace("w4memshakim.jsp?JB="+GetJB()+"&MSD=<m:out expr='$G(MSD)' />")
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
     <m:out expr='$$^%W1DICT("FILECREATINGFORGAP")' />

   </td>
  </tr>
  </table>

 <m:if expr='$G(%ARG("WAIT"))' >
  <table style="direction:<m:out expr='$$^%W1DIR' />;font-size:<m:out expr='$$^W3FSZ(14)' />"><tr><td><m:out expr='$$^%W1DICT("WAIT")' /></td></tr></table>
 </m:if>

 <m:if expr='+$G(%ARG("WAIT"))=0' >
 <table dir="<m:out expr="$$^%W1DIR" />" border="0" width="100%" style="font-size:<m:out expr='$$^W3FSZ(12)' />">
   <tr>

      <td dir="LTR""><m:exec expr='D ^%W1DAT("MEDAT",+$H,$$^%W1DICT("FROMDATE"))' /> </td>
      <td dir="LTR"><m:exec expr='D ^%W1DAT("ADDAT",+$H,$$^%W1DICT("UNTILDATE"))' /> </td>
      <td><m:exec expr='D ROUNDBUT^%W1JS("sbm",$$^%W1DICT("SUBMIT"),"Submit()","color:green","wh,22")' /></td>
      <td><m:exec expr='D ROUNDBUT^%W1JS("backid",$$^%W1DICT("BACK"),"Back()","color:red","wh,22")' /></td>
   </tr> 

  </table>
 </m:if>
 </div>
 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































