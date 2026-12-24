<html>
<!-- -------------------- w4dbithmhd.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS,^W4IN S DTZ=$$^W4DZ' />

<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="w4proc.jsp" %>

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

   PutHrf("REPBACK",parent.location.href)

   var prm="w4dbithmhd.Submit;"
   var a=<m:serverExec expr='D PUT^%W1PRM("REPNAME","DELETEDBIDSLIST") W 1' varName='PRM' varValue='prm' />

   var to="w4dbithmrep.jsp?JB="+GetJB()+"&MEDAT="+Dat("MEDAT")+"&ADDAT="+Dat("ADDAT")

   parent.rep.location.replace(to)
   self.location.replace(self.location.href+"&WAIT=1")
} 

function Back()
{
   //if ( BackHref("HRFB",parent) ) return ;
   var win=parent
   <%@ include file="w4prsmnback.jsp" %>
   <m:if expr='+$$NEWMENU^W4PRM=0'>
    parent.location.replace("w4dlvreports.jsp?JB="+GetJB())
    return
   </m:if>

   parent.location.replace("w5bo.jsp?JB="+GetJB())
} 

function OnLoad()
{
 PutHrf("HRFB-S",HrefWithoutFirst(parent))
}

</script>
</head>

<body onLoad='OnLoad()' >

 <div align="center">

  <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">

   <span style="color:white"><m:out expr='$$H2U^%L1FRM($$^W3MSDG($$GETP^%W1PRM("MSD")))' /> : </span>
   <m:out expr='$$^%W1DICT("DELETEDBIDSLIST")' />

   </td>
  </tr>
  </table>

 <m:if expr='$G(%ARG("WAIT"))' >
  <table style="direction:<m:out expr='$$^%W1DIR' />;font-size:<m:out expr='$$^W3FSZ(14)' />"><tr><td><m:out expr='$$^%W1DICT("WAIT")' /></td></tr></table>
 </m:if>

 <m:if expr='+$G(%ARG("WAIT"))=0' >
 <table dir="<m:out expr="$$^%W1DIR" />" border="0" width="80%" style="font-size:<m:out expr='$$^W3FSZ(12)' />">
   <tr>

      <td dir="LTR""><m:exec expr='D ^%W1DAT("MEDAT",DTZ,$$^%W1DICT("FROMDATE"))' /> </td>
      <td dir="LTR"><m:exec expr='D ^%W1DAT("ADDAT",DTZ,$$^%W1DICT("UNTILDATE"))' />
      </td>
      <td width="10%">&nbsp;</td>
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


















































































































































































