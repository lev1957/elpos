<html>
<!-- -------------------- w4graphyshd.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS,^W4CSS,^W4IN S DTZ=$S($$^W4LKH:+$H,1:P1DZ)' />

<script>

<%@ include file="w1proc.jsp" %>


function Submit()
{
   PutHrf("REPBACK",parent.location.href)
   var prm="w4graphyshd.Submit;"

   var a=<m:serverExec expr='D PUT^%W1PRM("REPNAME","YEARCOMPARISONGRAPH") W 1' varName='PRM' varValue='prm' />

   var to="w4graphys1.jsp?JB="+GetJB()+"&YY1="+GetVl("DATID1yy")+"&YY2="+GetVl("DATID2yy")+"&MM1="+GetVl("DATID1mm")+"&MM2="+GetVl("DATID2mm")+"&FIRST=1"

   var i,vl,days="" 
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
}

</script>
</head>

<body onLoad='OnLoad()' >

 <div align="center" dir="<m:out expr='$$^%W1DIR' />">
 <m:exec expr='D ^%W1HD("YEARCOMPARISONGRAPH")' />

 <table border="0" width="100%" style="font-size:<m:out expr='$$^W3FSZ(12)' />">
   <tr>
      <td>&nbsp;</td>
      <m:exec expr="D YY1^W4GRPHYS" />
      <td>&nbsp;</td>
      <m:exec expr="D YY2^W4GRPHYS" />
      <td>&nbsp;</td>
      <m:exec expr="D MEADMM^W4GRPHYY" />
      <td width="1%">&nbsp</td>
      <td width="30%">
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


















































































































































































