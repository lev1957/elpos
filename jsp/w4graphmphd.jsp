<html>
<!-- -------------------- w4graphmphd.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS,^W4CSS,^W4IN S DTZ=$S($$^W4LKH:+$H,1:P1DZ)' />

<script>

<%@ include file="w1proc.jsp" %>


function Submit()
{
  <m:if expr='+$G(%ARG("START"))=0'> 
   PutHrf("REPBACK-S",parent.location.href)
  </m:if>

   var prm="w4yomhd.Submit;"

   var a=<m:serverExec expr='D PUT^%W1PRM("REPNAME","MONTHPROFITGRAPH") W 1' varName='PRM' varValue='prm' />
   var to="w4graphmp1.jsp?JB="+GetJB()+"&YY="+GetVl("DATIDyy")+"&MM="+GetVl("DATIDmm")+"&FIRST=1" //+"&MESHAA="+GetVl("MESHAAhr")+"&ADSHAA="+GetVl("ADSHAAhr")
   var days=""
   var vl
   for ( i=1 ; i < 8 ; i++ )
   {
     vl=GetVl("day"+i)
     if ( vl !=1 ) vl=0
     days=days+vl+""
   }
   to=to+"&DAYS="+days
   parent.rep.location.replace(to)
   GetId("prep").style.visibility="visible"
} 

function PrepPrint()
{
  var hrf=HrefWithoutFirst(parent.rep)
  hrf=HrefWithoutPrmS(hrf,"&PRINT")
  hrf=hrf+"&PRINT=1"
  parent.rep.location.replace(hrf)
  GetId("prep").style.visibility="hidden"
  GetId("prn").style.visibility="visible"
}

function Print()
{
 parent.rep.print()
}

function Back()
{
   if ( BackHref("HRFB",parent) ) return ;
   parent.location.replace("w4graph.jsp?JB="+GetJB())
} 

function OnLoad()
{
 <m:if expr='$G(%ARG("START"))'>
  Submit()
 </m:if>
}

</script>
</head>

<body onLoad='OnLoad()' >

 <div align="center" dir="<m:out expr='$$^%W1DIR' />">
 <m:exec expr='D ^%W1HD("MONTHPROFITGRAPH")' />

 <table border="0" width="80%" style="font-size:<m:out expr='$$^W3FSZ(12)' />">
   <tr>
      <td>&nbsp;</td>
       <m:exec expr="D YY^W4GRPHYP" />

      <td><m:out expr='$$^%W1DICT("MM")' />&nbsp;
       <m:exec expr='D SELMM^W4YOM' />
      </td>
      <td width="40%">
       <m:exec expr='D DAYS^W4GRPHMP' />
      </td>
      <td><m:exec expr='D ROUNDBUT^%W1JS("sbm",$$^%W1DICT("SUBMIT"),"Submit()","color:green","wh,22")' /></td>
      <td><m:exec expr='D ROUNDBUT^%W1JS("prep",$$^%W1DICT("PREPPRINT"),"PrepPrint()","color:blue;visibility:hidden","wh,22")' /></td>
      <td><m:exec expr='D ROUNDBUT^%W1JS("prn",$$^%W1DICT("PRINT"),"Print()","color:blue;visibility:hidden","wh,22")' /></td>
      <td><m:exec expr='D ROUNDBUT^%W1JS("backid",$$^%W1DICT("BACK"),"Back()","color:red","wh,22")' /></td>
     
   </tr> 

  </table>

 </div>
 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































