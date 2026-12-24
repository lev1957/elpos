<html>
<!-- -------------------- w4rstgnethd.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS,^W4IN S DTZ=+$H' />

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
   GetId("tdprn").style.display=""
   GetId("tdsend").style.display=""

   var prm="w4rstgnethd.Submit;"
   var a=<m:serverExec expr='D PUT^%W1PRM("REPNAME","MNYREP") W 1' varName='PRM' varValue='prm' />

   var to="w4rstgnetrep.jsp?JB="+GetJB()+"&MEDAT="+Dat("MEDAT")+"&ADDAT="+Dat("ADDAT")+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MSD=<m:out expr='$G(%ARG("MSD"))' />"

   parent.rep.location.replace(to)
} 

function Print()
{
   parent.rep.print()
} 

function SendAgain()
{
 parent.rep.ShowSend()
} 

function Back()
{
   parent.location.replace("w3stam.jsp?JB="+GetJB())
   return
   if ( BackHref("HRFB",parent) ) return ;
   //parent.location.replace("w4service.jsp?JB="+GetJB())
} 

function OnLoad()
{
}

</script>
</head>

<body onLoad='OnLoad()' >

 <div align="center">

  <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">

     <span style="color:white"><m:out expr='$$H2U^%L1FRM($$^W3MSDG($$GET^%W1PRM("MSD")))' /> : </span>
     <m:out expr='$$^%W1DICT("RSTGNETPROTOCOL")' />

   </td>
  </tr>
  </table>

 <table id="TbDat" dir="<m:out expr="$$^%W1DIR" />" border="0" width="90%" style="font-size:<m:out expr='$$^W3FSZ(12)' />">
   <tr>
      <m:if expr='+$$1024^W4WDSCR=0'>
      <td width="20%">&nbsp;</td>
      </m:if>

      <td dir="LTR" width="20%"><m:exec expr='D ^%W1DAT("MEDAT",$$MEDAT^W4MNYALL(+$H),$$^%W1DICT("FROMDATE"))' /> </td>
      <td dir="LTR" width="25%"><m:exec expr='D ^%W1DAT("ADDAT",$$ADDAT^W4MNYALL(+$H),$$^%W1DICT("UNTILDATE"))' /> </td>
      <td width="15%">&nbsp;</td> 
      <td><m:exec expr='D ROUNDBUT^%W1JS("sbm",$$^%W1DICT("SUBMIT"),"Submit()","color:green","wh,22")' /></td>
      <td id="tdprn" style="display:none"><m:exec expr='D ROUNDBUT^%W1JS("prn",$$^%W1DICT("PRINT"),"Print()","color:blue","wh,22")' /></td>
      <td><m:exec expr='D ROUNDBUT^%W1JS("backid",$$^%W1DICT("BACK"),"Back()","color:red","wh,22")' /></td>
      <td id="tdsend" style="display:none"><m:exec expr='D ROUNDBUT^%W1JS("send",$$^%W1DICT("SENDAGAIN"),"SendAgain()","color:darkblue","wh,22")' /></td>
   </tr> 

  </table>

 </div>
 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































