<html>
<!-- -------------------- w4dmzprhd.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS' />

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

   PutHrf("REPBACK",parent.location.href)
   var prm="w4dmzprhd.Submit;"

   <m:if expr='$$^W4MTAW' >
   var a=<m:serverExec expr='D PUT^%W1PRM("REPNAME","ITEMSSALEPERWAITERSREPORT") W 1' varName='PRM' varValue='prm' />
   </m:if>

   <m:if expr='+$$^W4MTAW=0' >
   var a=<m:serverExec expr='D PUT^%W1PRM("REPNAME","ITEMSSALEPERCASHIERSREPORT") W 1' varName='PRM' varValue='prm' />
   </m:if>

   var to="w4dmzprep.jsp?JB="+GetJB()+"&MEDAT="+Dat("MEDAT")+"&ADDAT="+Dat("ADDAT")+"&FIRST=1&SHOW=1"
   parent.location.replace(to)
} 

function Back()
{
   var win=parent
   <%@ include file="w4prsmnback.jsp" %>

   <m:if expr='+$$NEWMENU^W4PRM=0'>
    parent.location.replace("w4dp.jsp?JB="+GetJB())
    return
   </m:if>

   parent.location.replace("w5bo.jsp?JB="+GetJB())
} 

function OnLoad()
{
}

</script>
</head>

<body onLoad='OnLoad()' >

 <div align="center">
 <m:exec expr='D ^%W1HD("ITEMSSALEPERWAITERSREPORT")' />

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


















































































































































































