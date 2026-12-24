<html>
<!-- -------------------- w4mrkmhd.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS,^W4IN S DTZ=$S($$GET^%W1PRM("W4LKH"):+$H,1:P1DZ)' />

<script>

<%@ include file="w1proc.jsp" %>

function MeDat()
{
}

function AdDat()
{
}

function Submit()
{
   if ( DatVld("MEDAT")===false ) return ; 
   if ( DatVld("ADDAT")===false ) return ; 

   var rkz=GetVl("conc")
   PutHrf("REPBACK",parent.location.href)
   var prm="w4mrkmhd.Submit;"
   var a=<m:serverExec expr='D PUT^%W1PRM("REPNAME","MRKMREPORT") W 1' varName='PRM' varValue='prm' />

   var to="w4mrkmrep.jsp?JB="+GetJB()+"&MEDAT="+Dat("MEDAT")+"&ADDAT="+Dat("ADDAT")+"&RKZ="+rkz

   parent.rep.location.replace(to)
   self.location.replace(self.location.href+"&WAIT=1")
} 

function Back()
{
   //alert("BACK")
   if ( BackHref("HRFB",parent) ) return ;
   parent.location.replace("w4repnet.jsp?JB="+GetJB())
} 

function OnLoad()
{
 //PutHrf("HRFB-S",HrefWithoutFirst(parent))
}

</script>
</head>

<body onLoad='OnLoad()' >

 <div align="center">
 <m:exec expr='D ^%W1HD($S($$^W4NETM:"MRKMREPORT",1:"SHIFTREPORT"))' />

 <m:if expr='$G(%ARG("WAIT"))' >
  <table style="direction:<m:out expr='$$^%W1DIR' />;font-size:<m:out expr='$$^W3FSZ(14)' />"><tr><td><m:out expr='$$^%W1DICT("WAIT")' /></td></tr></table>
 </m:if>

 <m:if expr='+$G(%ARG("WAIT"))=0' >
 <table dir="<m:out expr="$$^%W1DIR" />" border="0" width="100%" style="font-size:<m:out expr='$$^W3FSZ(12)' />">
   <tr>
      <m:if expr='+$$1024^W4WDSCR=0'>
      <td width="15%">&nbsp;</td>
      </m:if>

      <td dir="LTR""><m:exec expr='D ^%W1DAT("MEDAT",DTZ,$$^%W1DICT("FROMDATE"))' /> </td>
      <td dir="LTR"><m:exec expr='S %W1DAT("=")="" D ^%W1DAT("ADDAT",DTZ,$$^%W1DICT("UNTILDATE"))' /> </td>
      <td width="10%">&nbsp;</td>
      <td><input type="checkbox" id="conc"><m:out expr='$$^%W1DICT("CONCPERDATE")' />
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


















































































































































































