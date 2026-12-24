<html>
<!-- -------------------- w4graphmshd.jsp ---------------- -->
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
   var prm="w4yomhd.Submit;"

   var a=<m:serverExec expr='D PUT^%W1PRM("REPNAME","MONTGRAPHCOMPARISON") W 1' varName='PRM' varValue='prm' />
   var to="w4graphms1.jsp?JB="+GetJB()+"&YY1="+GetVl("DATID1yy")+"&MM1="+GetVl("DATID1mm")+"&YY2="+GetVl("DATID2yy")+"&MM2="+GetVl("DATID2mm")+"&FIRST=1"
   var days=""
   var vl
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

  <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td>

     <span style="color:white"><m:out expr='$$H2U^%L1FRM($$^W3MSDG($$GET^%W1PRM("MSD")))' /> : </span>
     <m:out expr='$$^%W1DICT("MONTHGRAPHCOMPARISON")' />

   </td>
  </tr>
  </table>

 <table border="0" width="80%" style="font-size:<m:out expr='$$^W3FSZ(12)' />">
   <tr>
      <td>&nbsp;</td>
      <m:exec expr="D YY1^W4GRPHMS" />
      <td>
       <m:exec expr='D MM1^W4GRPHMS' />
      </td>
      <m:exec expr="D YY2^W4GRPHMS" />
      <td>
       <m:exec expr='D MM2^W4GRPHMS' />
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


















































































































































































