<html>
<!-- -------------------- w3dparhd.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS' />

<script>

<%@ include file="w1proc.jsp" %>


function Submit()
{
   if ( DatVld("MEDAT")===false ) return ; 
   if ( DatVld("ADDAT")===false ) return ; 

   PutHrf("REPBACK",parent.location.href)
   var prm="w3dparhd.Submit;"
   var a=<m:serverExec expr='D PUT^%W1PRM("REPNAME","ITEMSSALEPERORT") W 1' varName='PRM' varValue='prm' />

   var to="w3dparrep.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&MEDAT="+Dat("MEDAT")+"&ADDAT="+Dat("ADDAT")+"&FIRST=1&SHOW=1"
   parent.location.replace(to)
} 

function Back()
{
   parent.location.replace("w3bor.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MSD=<m:out expr='$G(%ARG("MSD"))' />&OLD=1")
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

     <span style="color:white"><m:out expr='$$RESTNAME^W3DPAR' /> : </span>
     <m:out expr='$$^%W1DICT("ITEMSSALEREPORT")' />

   </td>
  </tr>
  </table>

 <m:if expr='$G(%ARG("WAIT"))' >
  <table style="direction:<m:out expr='$$^%W1DIR' />;font-size:<m:out expr='$$^W3FSZ(14)' />"><tr><td><m:out expr='$$^%W1DICT("WAIT")' /></td></tr></table>
 </m:if>

 <m:if expr='+$G(%ARG("WAIT"))=0' >
 <table dir="<m:out expr="$$^%W1DIR" />" border="0" width="80%" style="font-size:<m:out expr='$$^W3FSZ(12)' />">
   <tr>

      <td dir="LTR"" width="30%"><m:exec expr='D ^%W1DAT("MEDAT",+$H,$$^%W1DICT("FROMDATE"))' /> </td>
      <td width="10%">&nbsp;</td>
      <td dir="LTR" width="30%"><m:exec expr='S %W1DAT("=")="" D ^%W1DAT("ADDAT",+$H,$$^%W1DICT("UNTILDATE"))' /> </td>
      <td width="15%">&nbsp;</td>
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


















































































































































































