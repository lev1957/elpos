<html>
<!-- -------------------- w4yomhd.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS,^W4IN S DTZ=$S($$^W4LKH:+$H,1:P1DZ)' />

<script>

<%@ include file="w1proc.jsp" %>


function Submit()
{
   if ( VldMM("DATIDmm")===false ) return ; 
   if ( VldYY("DATIDyy")===false ) return ; 

   PutHrf("REPBACK",parent.location.href)
   var prm="w4yomhd.Submit;"

   var a=<m:serverExec expr='D PUT^%W1PRM("REPNAME","MONTHPERDAYSREPORT") W 1' varName='PRM' varValue='prm' />

   parent.rep.location.replace("w4yomrep.jsp?JB="+GetJB()+"&YYMM="+GetVl("DATIDyy")+GetVl("DATIDmm")+"&MESHAA="+GetVl("MESHAAhr")+"&ADSHAA="+GetVl("ADSHAAhr"))
   self.location.replace(self.location.href+"&WAIT=1")
} 

function Back()
{
   if ( BackHref("HRFB",parent) ) return ;
   parent.location.replace("w4reports.jsp?JB="+GetJB())
} 

function OnLoad()
{
}

</script>
</head>

<body onLoad='OnLoad()' >

 <div align="center" dir="<m:out expr='$$^%W1DIR' />">

 <m:exec expr='D ^%W1HD("MONTHPERDAYSREPORT")'/>

 <m:if expr='$G(%ARG("WAIT"))' >
  <table style="font-size:<m:out expr='$$^W3FSZ(14)' />"><tr><td><m:out expr='$$^%W1DICT("WAIT")' /></td></tr></table>
 </m:if>

 <m:if expr='+$G(%ARG("WAIT"))=0' >
 <table border="0" width="100%" style="font-size:<m:out expr='$$^W3FSZ(12)' />">
   <tr>
      <td>&nbsp;</td>
      <td><m:out expr='$$^%W1DICT("YY")' />&nbsp;<input id="DATIDyy" size=1 maxlength=2 value='<m:out expr='$$GG^%L1DC($H)'/>' onFocus='this.select()' </td>
      <td><m:out expr='$$^%W1DICT("MM")' />&nbsp;
       <m:exec expr='D SELMM^W4YOM' />
      </td>
      <td width="5%"><m:out expr='$$^%W1DICT("MESHAA")' /></td>
      <td><m:exec expr='D TIMENEW^%W1DAT("MESHAA","","",.5)' /> </td>
      <td width="5%"><m:out expr='$$^%W1DICT("ADSHAA")' /></td>
      <td><m:exec expr='D TIMENEW^%W1DAT("ADSHAA","","",.5)' /> </td>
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


















































































































































































