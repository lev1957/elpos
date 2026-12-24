<html>
<!-- -------------------- w4shv.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4BO")' />
</m:if>
<m:exec expr='S EEFROM="W4BO" D ^W3CSS D:$G(%ARG("MSD")) PUT^%W1PRM("MSD",%ARG("MSD"))' /> 
<m:exec expr='I +$G(MSD)=0 S MSD=$$GET^%W1PRM("MSD")' />

<script>

<%@ include file="w1proc.jsp" %>

function ShowSends(det)
{
   if ( typeof det== 'undefined' ) det=""
   if ( DatVld("MEDAT")===false ) return ; 
   if ( DatVld("ADDAT")===false ) return ; 

   PutHrf("REPBACK",self.location.href)
   var prm="w4shv.Submit;"

   var to="w4shvrep.jsp?JB="+GetJB()+"&MSD=<m:out expr='$G(MSD)' />&MEDAT="+Dat("MEDAT")+"&ADDAT="+Dat("ADDAT")+"&FIRST=1&SHOW=1&DET="+det
   document.writeln("<div dir='<m:out expr='$$^%W1DIR' />' style='text-align:center;font-size:12pt;<m:out expr='$$FONTFM^W3CSS' />' ><m:out expr='$$^%W1DICT("WAIT")' /><\/div>")
   self.location.replace(to)
} 

function ShowReady2Transmit()
{
   PutHrf("REPBACK",self.location.href)
   var to="w4repshv.jsp?JB="+GetJB()+"&ASM=&FIRST=1"
   CallIfr(to,"ifr",self,1000,"90%","90%")
} 

function Back()
{
 var prm='w4shv.Back'
 var hrf=<m:serverExec expr='W $$GET^%W1PRM("HRFS") D KILL^%W1PRM("HRFS")' varName='PRM' varValue='prm' />
 hrf=unescape(hrf)

 <%@ include file="w4prsmnback.jsp" %>

 //alert("hrf="+hrf)

 if (hrf.indexOf("UNDEF") > -1 || hrf == '')
  {
   self.location.replace("w4bo.jsp?JB="+GetJB()+"&MSD=<m:out expr='$G(MSD)' />")
   return
  }

 self.location.href=hrf
} 

function OnLoad()
{
}

</script>
</head>

<body onLoad='OnLoad()' >

 <div align="center">

 <m:exec expr='D ^%W1HD("SHVAREPORTS")' />

 <m:if expr='$G(%ARG("WAIT"))' >
  <table style="direction:<m:out expr='$$^%W1DIR' />;font-size:<m:out expr='$$^W3FSZ(14)' />"><tr><td><m:out expr='$$^%W1DICT("WAIT")' /></td></tr></table>
 </m:if>

 <m:if expr='+$G(%ARG("WAIT"))=0' >
 <table dir="<m:out expr="$$^%W1DIR" />" border="0" width="98%" style="font-size:<m:out expr='$$^W3FSZ(12)' />">
   <tr>
      <td dir="LTR"" ><m:exec expr='D ^%W1DAT("MEDAT",+$H,$$^%W1DICT("FROMDATE"))' /> </td>
      <td dir="LTR" ><m:exec expr='D ^%W1DAT("ADDAT",+$H,$$^%W1DICT("UNTILDATE"))' /> </td>
      <td width="5%">&nbsp;</td>
      <td><m:exec expr='D ROUNDBUT^%W1JS("short",$$^%W1DICT("SHOWSHORTFORM"),"ShowSends(0)","color:darkgreen","wh,22,,225")' /></td>
      <td><m:exec expr='D ROUNDBUT^%W1JS("det",$$^%W1DICT("SHOWDETAILFORM"),"ShowSends(1)","color:darkgreen","wh,22,,225")' /></td>
   </tr> 
   <tr>
      <td colspan="3">&nbsp;</td>
      <td><m:exec expr='D ROUNDBUT^%W1JS("ready",$$^%W1DICT("SHOWREADY2TRANSMIT"),"ShowReady2Transmit()","color:green","wh,22,,225")' /></td>
      <td><m:exec expr='D ROUNDBUT^%W1JS("backid",$$^%W1DICT("BACK"),"Back()","color:red","wh,22,,225")' /></td>
   </tr>
  </table>
 </m:if>
 </div>
 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































