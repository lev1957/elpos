<html>
<!-- -------------------- w4parmhhd.jsp ---------------- -->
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

   var prm="w4parmhhd.Submit;"
   var a=<m:serverExec expr='D PUT^%W1PRM("REPNAME","MANYREPORT") W 1' varName='PRM' varValue='prm' />

   var to="w4parmhreport.jsp?JB="+GetJB()+"&MEDAT="+Dat("MEDAT")+"&ADDAT="+Dat("ADDAT")+"&SHOW=.5"

   parent.rep.document.write="WAIT"
   setTimeout(function(){parent.rep.location.replace(to)},500)
} 

function Back()
{
   if ( BackHref("HRFB",parent) ) return ;
} 

function OnLoad()
{
}

</script>
</head>

<body onLoad='OnLoad()' >

 <div align="center">
  <m:exec expr='D ^%W1HD("CHANGEPRICEPROTOCOL")' />

 <table dir="<m:out expr="$$^%W1DIR" />" border="0" width="100%" style="font-size:<m:out expr='$$^W3FSZ(12)' />">
   <tr>
      <m:if expr='+$$1024^W4WDSCR=0'>
      <td width="20%">&nbsp;</td>
      </m:if>

      <td dir="LTR"><m:exec expr='D ^%W1DAT("MEDAT",DTZ,$$^%W1DICT("FROMDATE"))' /> </td>
      <td dir="LTR"><m:exec expr='S %W1DAT("=")="" D ^%W1DAT("ADDAT",DTZ,$$^%W1DICT("UNTILDATE"))' /> </td>
      <td>&nbsp;</td> 
      <td><m:exec expr='D ROUNDBUT^%W1JS("sbm",$$^%W1DICT("SUBMIT"),"Submit()","color:green","wh,22")' /></td>
      <td><m:exec expr='D ROUNDBUT^%W1JS("backid",$$^%W1DICT("BACK"),"Back()","color:red","wh,22")' /></td>
   </tr> 

  </table>

 </div>
 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































