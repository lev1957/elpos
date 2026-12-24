<html>
<!-- -------------------- w4graphyyhd.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS,^W4CSS,^W4IN S DTZ=$S($$^W4LKH:+$H,1:P1DZ)' />

<script>

<%@ include file="w1proc.jsp" %>

function Err(Id)
{
  MsgA("WRONGVALUE")
  GetId(Id).focus()
}

function Submit()
{
   var yy1=GetVl("DATID1yy")
   var yy2=GetVl("DATID2yy")
   if ( +yy2 < +yy1 ) { MsgA("INVALIDRANGE") ; return }

   var mm1=GetVl("DATID1mm")
   var mm2=GetVl("DATID2mm")
   //alert("mm1="+mm1+"  mm2="+mm2)
   if ( +mm2 < +mm1 ) { MsgA("INVALIDRANGE") ; return }

   PutHrf("REPBACK",parent.location.href)
   var prm="w4graphyyhd.Submit;"

   var a=<m:serverExec expr='D PUT^%W1PRM("REPNAME","YEARSPROFITGRAPH") W 1' varName='PRM' varValue='prm' />
   var to="w4graphyy1.jsp?JB="+GetJB()+"&YY1="+GetVl("DATID1yy")+"&YY2="+GetVl("DATID2yy")+"&MM1="+GetVl("DATID1mm")+"&MM2="+GetVl("DATID2mm")+"&FIRST=1"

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
 <m:exec expr='D ^%W1HD("YEARSPROFITGRAPH")' />

 <table border="0" width="90%" style="font-size:<m:out expr='$$^W3FSZ(12)' />">
   <tr>
      <td>&nbsp;</td>
      <m:exec expr="D MEAD^W4GRPHYY" />
      <td>&nbsp;</td>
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


















































































































































































